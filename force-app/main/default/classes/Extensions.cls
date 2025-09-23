public virtual with sharing class Extensions {

    public enum ActionTypes {
        APEX,
        FLOW,
        STANDARD,
        EXTERNAL_SERVICE,
        SEND_NOTIFICATION,
        STEP_AGX_BACKGROUND,
        DYNAMIC_SEND_SURVEY_INVITATION,
        OUTBOUND_MESSAGE,
        BATCH_JOB_ACTION,
        STEP_AGX_INTERACTIVE,
        DISCOVERY_PREDICT,
        API
    }
    
    public ApexExtensionsFindResults find(Type interfaceType) { 
        // Extract interface name and namespace 
        String fullName = interfaceType.toString();
        String simpleName = interfaceType.getName();
        String interfaceName = simpleName;
        String namespacePrefix = fullName.replace(simpleName, '');
        String interfaceNamespace = namespacePrefix.endsWith('.') ? namespacePrefix.substring(0, namespacePrefix.length() - 1) : null;            
        return find(interfaceName, interfaceNamespace);
    }

    public List<ActionExtensionsFindResult> find(ActionTypes type) {
        // Convert enum name to lowercase and remove underscores for REST API endpoint usage
        String actionType = type.name().replaceAll('_', '').toLowerCase();
        return find(actionType);
    }        

    public List<ActionExtensionsFindResult> find(String actionType) { 
        // Query for given action type
        String orgDomainUrl = URL.getOrgDomainUrl().toExternalForm(); // Org Domain scoped callouts do not require named credentials
        String sessionId = UserInfo.getSessionId();        
        HttpRequest req = new HttpRequest();
        req.setEndpoint(actionType == 'standard' 
            ? orgDomainUrl + '/services/data/v64.0/actions/standard'
            : orgDomainUrl + '/services/data/v64.0/actions/custom/' + actionType);
        req.setMethod('GET');
        req.setHeader('Authorization', 'Bearer ' + sessionId);
        req.setHeader('Content-Type', 'application/json');        
        Http http = new Http();        
        HttpResponse res = http.send(req);        
        if (res.getStatusCode() != 200) {
            throw new CalloutException('REST API call failed: ' + res.getStatus() + ' - ' + res.getBody()); }
        // Parse the JSON response
        ActionResponse actionResponse = (ActionResponse) JSON.deserialize(res.getBody(), ActionResponse.class);        
        // Convert to ActionExtensionsFindResult list
        List<ActionExtensionsFindResult> results = new List<ActionExtensionsFindResult>();        
        // Check if actions array exists and is not null
        if (actionResponse.actions != null) {
            for (Action action : actionResponse.actions) {
                ActionExtensionsFindResult result = new ActionExtensionsFindResult();
                result.name = action.name;
                result.label = action.label;
                result.labelQualified = String.format('{0} ({1})', new List<Object>{action.label, actionType});            
                if (actionType == 'standard') {
                    result.action = Invocable.Action.createStandardAction(action.name);
                } else {
                    result.action = Invocable.Action.createCustomAction(actionType, action.name);
                }            
                results.add(result);
            }
        }
        return results;
    }
    
    @TestVisible
    private ApexExtensionsFindResults find(String interfaceName, String interfaceNamespace) {
        // Query ApexTypeImplementor with ApexClass join to filter for valid, active, concrete classes
        return new ApexExtensionsFindResults(queryApexTypeImplementors(interfaceName, interfaceNamespace));
    }
    
    @TestVisible
    protected virtual List<ApexTypeImplementor> queryApexTypeImplementors(String interfaceName, String interfaceNamespace) {
        return [
            SELECT Id, ClassName, ClassNamespacePrefix, InterfaceName, InterfaceNamespacePrefix, IsConcrete, ApexClass.IsValid, ApexClass.Status
            FROM ApexTypeImplementor 
            WHERE InterfaceName = :interfaceName 
              AND InterfaceNamespacePrefix = :interfaceNamespace
              AND IsConcrete = true
              AND ApexClass.IsValid = true 
              AND ApexClass.Status = 'Active'
            WITH USER_MODE
            ORDER BY ClassName                
        ];
    }

    public class ActionExtensionsFindResult {
        public String name;
        public String label;
        public String labelQualified;
        public Invocable.Action action;
    }
    
    public class ActionResponse {
        public List<Action> actions = new List<Action>();
    }
    
    public class Action {
        public String label;
        public String name;
        public String type;
        public String url;
    }
        
    public class ApexExtensionsFindResults {
        private List<ApexTypeImplementor> implementors;
        
        public ApexExtensionsFindResults(List<ApexTypeImplementor> implementors) {
            this.implementors = implementors;
        }

        public List<Type> toTypes() {
            List<Type> types = new List<Type>();
            for (ApexTypeImplementor impl : this.implementors) {
                Type classType = Type.forName(impl.ClassNamespacePrefix, impl.ClassName);
                if (classType != null) {
                    types.add(classType);
                }
            }
            return types;
        }
        
        public List<ApexExtensionsFindResult> toNames() {
            List<ApexExtensionsFindResult> results = new List<ApexExtensionsFindResult>();
            for (ApexTypeImplementor impl : this.implementors) {
                ApexExtensionsFindResult result = new ApexExtensionsFindResult();                
                // Set name (fully qualified class name)
                String fullyQualifiedClassName = impl.ClassName;
                if (String.isNotBlank(impl.ClassNamespacePrefix)) {
                    fullyQualifiedClassName = String.format('{0}.{1}', new List<Object>{impl.ClassNamespacePrefix, impl.ClassName});
                }
                result.name = fullyQualifiedClassName;                
                // Set label (formatted class name)
                String label = impl.ClassName.replaceAll('(?<=[a-z])(?=[A-Z])|(?<=\\.)(?=[A-Z])', ' ');
                if (String.isNotBlank(impl.ClassNamespacePrefix)) {
                    label = String.format('{0} ({1})', new List<Object>{label, impl.ClassNamespacePrefix});
                }
                result.label = label;                
                results.add(result);
            }
            return results;
        }
    }
    
    public class ApexExtensionsFindResult {
        public String name;
        public String label;
    }
    
    // Test interface and implementors for Apex testing purposes
    public interface TestInterface {
        void execute();
    }
    public class TestInterfaceImplementation implements TestInterface {
        public void execute() {
            System.debug('TestInterfaceImplementation.execute() called');
        }
    }
    public class AnotherTestImplementation implements TestInterface {
        public void execute() {
            System.debug('AnotherTestImplementation.execute() called');
        }
    }
}