@IsTest
public class ExtensionsTest {
    
    @IsTest
    static void shouldFindClassImplementationsWhenUsingRealExtensions() {
        // Given a real Extensions instance
        Extensions extensions = new Extensions();    
        // When we find implementations for TestInterface
        Test.startTest();
        Extensions.ApexExtensionsFindResults results = extensions.find(Extensions.TestInterface.class);
        Test.stopTest();        
        // Then we should get valid results with our inner class implementations
        System.assertNotEquals(null, results, 'Results should not be null');                
        List<Extensions.ApexExtensionsFindResult> names = results.toNames();
        List<Type> types = results.toTypes();        
        System.assertEquals(names.size(), types.size(), 'Names and types should have the same size');
        System.assertEquals(2, types.size(), 'Should find 2 inner class implementations');        
        System.assertEquals('Extensions.AnotherTestImplementation', names[0].name, 'First class name should be inner class');
        System.assertEquals('Extensions.TestInterfaceImplementation', names[1].name, 'Second class name should be inner class');
        System.assertEquals('Extensions. Another Test Implementation', names[0].label, 'First class label should be formatted inner class');
        System.assertEquals('Extensions. Test Interface Implementation', names[1].label, 'Second class label should be formatted inner class');
    }    
    
    @IsTest
    static void shouldReturnEmptyResultsWhenInterfaceImplementorDoesNotExist() {
        // Given a real Extensions instance
        Extensions extensions = new Extensions();        
        // When we find implementations for a non-existent interface
        Test.startTest();
        Extensions.ApexExtensionsFindResults results = extensions.find(NonExistentImplInterface.class);
        Test.stopTest();        
        // Then we should get empty results
        System.assertNotEquals(null, results, 'Results should not be null');        
        System.assertEquals(0, results.toNames().size(), 'Should return 0 names for non-existent interface');
        System.assertEquals(0, results.toTypes().size(), 'Should return 0 types for non-existent interface');
    }
    
    @IsTest
    static void shouldFormatClassLabelsWithNamespaceInBracesForManagedPackages() {
        // Given a mocked Extensions instance for managed package scenarios
        ExtensionsMock extensionsMock = new ExtensionsMock('MyInterface', 'mypackage');        
        // When we find implementations and get their labels
        Test.startTest();
        Extensions.ApexExtensionsFindResults results = extensionsMock.find('MyInterface', 'mypackage');
        Test.stopTest();        
        // Then we should get properly formatted namespaced labels
        List<Extensions.ApexExtensionsFindResult> names = results.toNames();        
        System.assertEquals(2, names.size(), 'Should return 2 mock class names');        
        System.assertEquals('mypackage.NamespacedImpl', names[0].name, 'First class name should be namespaced');
        System.assertEquals('mypackage.AnotherNamespacedImpl', names[1].name, 'Second class name should be namespaced');        
        System.assertEquals('Namespaced Impl (mypackage)', names[0].label, 'First class label should include namespace in braces');
        System.assertEquals('Another Namespaced Impl (mypackage)', names[1].label, 'Second class label should include namespace in braces');
    }
    
    @IsTest
    static void shouldFormatClassLabelsWithTopLevelClasses() {
        // Given a mocked Extensions instance for top-level class scenarios
        ExtensionsMock extensionsMock = new ExtensionsMock('ICalculatorFunctions', null);        
        // When we find implementations and get their labels
        Test.startTest();
        Extensions.ApexExtensionsFindResults results = extensionsMock.find('ICalculatorFunctions', null);
        Test.stopTest();        
        // Then we should get properly formatted labels for top-level classes
        System.assertNotEquals(null, results, 'Results should not be null');        
        List<Extensions.ApexExtensionsFindResult> names = results.toNames();        
        System.assertEquals(1, names.size(), 'Should return 1 mock class name');        
        System.assertEquals('BinaryCalculatorFunctions', names[0].name, 'Class name should be top-level class');
        System.assertEquals('Binary Calculator Functions', names[0].label, 'Class label should be formatted top-level class');
    }
    
    @IsTest
    static void shouldFindActionsUsingActionTypes() {
        // Given a real Extensions instance with HTTP mock
        Extensions extensionsFactory = new Extensions();
        Test.setMock(HttpCalloutMock.class, new ExtensionsHttpMock());        
        // When we find actions using different ActionTypes
        Test.startTest();
        List<Extensions.ActionExtensionsFindResult> apexResults = extensionsFactory.find(Extensions.ActionTypes.APEX);
        List<Extensions.ActionExtensionsFindResult> flowResults = extensionsFactory.find(Extensions.ActionTypes.FLOW);
        List<Extensions.ActionExtensionsFindResult> standardResults = extensionsFactory.find(Extensions.ActionTypes.STANDARD);
        Test.stopTest();        
        // Then we should get valid results for each action type
        System.assertNotEquals(null, apexResults, 'Apex results should not be null');
        System.assertNotEquals(null, flowResults, 'Flow results should not be null');
        System.assertNotEquals(null, standardResults, 'Standard results should not be null');        
        System.assertEquals(2, apexResults.size(), 'Should return 2 Apex actions');        
        Extensions.ActionExtensionsFindResult calculateSumAction = apexResults[0];
        System.assertEquals('CalculateSumAction', calculateSumAction.name, 'First action should be CalculateSumAction');
        System.assertEquals('Calculate Sum', calculateSumAction.label, 'CalculateSumAction should have correct label');
        System.assertEquals('Calculate Sum (apex)', calculateSumAction.labelQualified, 'CalculateSumAction should have correct qualified label');
        System.assertNotEquals(null, calculateSumAction.action, 'CalculateSumAction should have an Invocable.Action');
        System.assertEquals('CalculateSumAction', calculateSumAction.action.getName(), 'CalculateSumAction action should have correct name');
        System.assertEquals('apex', calculateSumAction.action.getType(), 'CalculateSumAction action should have correct type');        
        Extensions.ActionExtensionsFindResult processTextAction = apexResults[1];
        System.assertEquals('ProcessTextAction', processTextAction.name, 'Second action should be ProcessTextAction');
        System.assertEquals('Process Text', processTextAction.label, 'ProcessTextAction should have correct label');
        System.assertEquals('Process Text (apex)', processTextAction.labelQualified, 'ProcessTextAction should have correct qualified label');
        System.assertNotEquals(null, processTextAction.action, 'ProcessTextAction should have an Invocable.Action');
        System.assertEquals('ProcessTextAction', processTextAction.action.getName(), 'ProcessTextAction action should have correct name');
        System.assertEquals('apex', processTextAction.action.getType(), 'ProcessTextAction action should have correct type');        
        System.assertEquals(9, flowResults.size(), 'Should return 9 Flow actions');
        Extensions.ActionExtensionsFindResult flowAction = flowResults[0];
        System.assertEquals('runtime_industries_recurrence__Schdlr', flowAction.name, 'First flow action should have correct name');
        System.assertEquals('Recurrence Schedule Flow', flowAction.label, 'First flow action should have correct label');
        System.assertEquals('Recurrence Schedule Flow (flow)', flowAction.labelQualified, 'First flow action should have correct qualified label');
        System.assertNotEquals(null, flowAction.action, 'Flow action should have an Invocable.Action');
        System.assertEquals('runtime_industries_recurrence__Schdlr', flowAction.action.getName(), 'Flow action should have correct name');
        System.assertEquals('flow', flowAction.action.getType(), 'Flow action should have correct type');        
        System.assertEquals(3, standardResults.size(), 'Should return 3 Standard actions');
        Extensions.ActionExtensionsFindResult standardAction = standardResults[0];
        System.assertEquals('chatterPost', standardAction.name, 'First standard action should have correct name');
        System.assertEquals('Post to Chatter', standardAction.label, 'First standard action should have correct label');
        System.assertEquals('Post to Chatter (standard)', standardAction.labelQualified, 'First standard action should have correct qualified label');
        System.assertNotEquals(null, standardAction.action, 'Standard action should have an Invocable.Action');
        System.assertEquals(null, standardAction.action.getName(), 'Standard action getName() should return null');
        System.assertEquals('chatterPost', standardAction.action.getType(), 'Standard action should have correct type');
    }
    
    @TestVisible
    private class ExtensionsHttpMock implements HttpCalloutMock {
        
        public HttpResponse respond(HttpRequest req) {
            HttpResponse res = new HttpResponse();
            res.setHeader('Content-Type', 'application/json');
            res.setStatusCode(200);            
            String endpoint = req.getEndpoint();            
            if (endpoint.contains('/actions/custom/apex')) {
                res.setBody('{"actions":[{"label":"Calculate Sum","name":"CalculateSumAction","type":"APEX","url":"/services/data/v65.0/actions/custom/apex/CalculateSumAction"},{"label":"Process Text","name":"ProcessTextAction","type":"APEX","url":"/services/data/v65.0/actions/custom/apex/ProcessTextAction"}]}');
            } else if (endpoint.contains('/actions/custom/flow')) {
                res.setBody('{"actions":[{"label":"Recurrence Schedule Flow","name":"runtime_industries_recurrence__Schdlr","type":"FLOW","url":"/services/data/v65.0/actions/custom/flow/runtime_industries_recurrence__Schdlr"},{"label":"Create Sales Contact Record","name":"sales_sfa_flows__CreateSalesContact","type":"FLOW","url":"/services/data/v65.0/actions/custom/flow/sales_sfa_flows__CreateSalesContact"},{"label":"Create Sales Lead Record","name":"sales_sfa_flows__CreateSalesLead","type":"FLOW","url":"/services/data/v65.0/actions/custom/flow/sales_sfa_flows__CreateSalesLead"},{"label":"Create Sales Person Account Record","name":"sales_sfa_flows__CreateSalesPA","type":"FLOW","url":"/services/data/v65.0/actions/custom/flow/sales_sfa_flows__CreateSalesPA"},{"label":"Deploy Data Kit Components","name":"sfdatakit__DeployDataKitComponents","type":"FLOW","url":"/services/data/v65.0/actions/custom/flow/sfdatakit__DeployDataKitComponents"},{"label":"Check Flow API Name","name":"standard_approvals__ChkFlowApiName","type":"FLOW","url":"/services/data/v65.0/actions/custom/flow/standard_approvals__ChkFlowApiName"},{"label":"Process Simple Approval","name":"standard_approvals__ProcSimpleAppvl","type":"FLOW","url":"/services/data/v65.0/actions/custom/flow/standard_approvals__ProcSimpleAppvl"},{"label":"Request Flow Activation","name":"standard_approvals__RqstFlowActv","type":"FLOW","url":"/services/data/v65.0/actions/custom/flow/standard_approvals__RqstFlowActv"},{"label":"Update Flow Definition Version Status","name":"standard_approvals__UpdtFlowDefVer","type":"FLOW","url":"/services/data/v65.0/actions/custom/flow/standard_approvals__UpdtFlowDefVer"}]}');
            } else if (endpoint.contains('/actions/standard')) {
                res.setBody('{"actions":[{"label":"Post to Chatter","name":"chatterPost","type":"STANDARD","url":"/services/data/v65.0/actions/standard/chatterPost"},{"label":"Enable Folder Support for a Content Workspace (Library)","name":"contentWorkspaceEnableFolders","type":"STANDARD","url":"/services/data/v65.0/actions/standard/contentWorkspaceEnableFolders"},{"label":"Create Task","name":"createTask","type":"STANDARD","url":"/services/data/v65.0/actions/standard/createTask"}]}');
            } else if (endpoint.contains('/actions/custom/externalservice')) {
                res.setBody('{"actions":[{"label":"Put Files By Id","name":"Test.putFilesById","type":"EXTERNAL_SERVICE","url":"/services/data/v65.0/actions/custom/externalservice/Test.putFilesById"}]}');
            } else if (endpoint.contains('/actions/custom/sendnotification')) {
                res.setBody('{"actions":[{"label":"Send Email Notification","name":"EmailNotification","type":"SEND_NOTIFICATION","url":"/services/data/v65.0/actions/custom/sendnotification/EmailNotification"},{"label":"Send SMS Notification","name":"SMSNotification","type":"SEND_NOTIFICATION","url":"/services/data/v65.0/actions/custom/sendnotification/SMSNotification"}]}');
            } else {
                res.setStatusCode(404);
                res.setBody('{"error":"Not Found"}');
            }            
            return res;
        }
    }
        
    public interface NonExistentImplInterface {
        void dummy();
    }    
    
    @TestVisible
    private class ExtensionsMock extends Extensions {
        private List<ApexTypeImplementor> allMockImplementors;
        private String testInterfaceName;
        private String testInterfaceNamespace;
        
        public ExtensionsMock(String testInterfaceName, String testInterfaceNamespace) {
            this.testInterfaceName = testInterfaceName;
            this.testInterfaceNamespace = testInterfaceNamespace;
            this.allMockImplementors = new List<ApexTypeImplementor>{
                createMockApexTypeImplementor('NamespacedImpl', 'mypackage', 'MyInterface', 'mypackage'),
                createMockApexTypeImplementor('AnotherNamespacedImpl', 'mypackage', 'MyInterface', 'mypackage'),
                createMockApexTypeImplementor('BinaryCalculatorFunctions', null, 'ICalculatorFunctions', null)
            };
        }
        
        /**
         * Helper method to create ApexTypeImplementor records from field values
         * This generates the JSON internally and creates mock data that matches the real structure
         */
        private ApexTypeImplementor createMockApexTypeImplementor(
            String className, 
            String classNamespacePrefix, 
            String interfaceName, 
            String interfaceNamespacePrefix
        ) {
            // Generate the JSON structure internally with default values
            String jsonString = '{' +
                '"attributes":{"type":"ApexTypeImplementor","url":"/services/data/v65.0/sobjects/ApexTypeImplementor/' + interfaceName + '-' + className + '"},' +
                '"Id":"000000000000000AAA",' +
                '"ClassName":"' + className + '",' +
                '"ClassNamespacePrefix":' + (classNamespacePrefix != null ? '"' + classNamespacePrefix + '"' : 'null') + ',' +
                '"InterfaceName":"' + interfaceName + '",' +
                '"InterfaceNamespacePrefix":' + (interfaceNamespacePrefix != null ? '"' + interfaceNamespacePrefix + '"' : 'null') + ',' +
                '"IsConcrete":true,' +
                '"ApexClass":{"attributes":{"type":"ApexClass","url":"/services/data/v65.0/sobjects/ApexClass/01pWs000009ni7ZIAQ"},"IsValid":true,"Status":"Active"}' +
            '}';
            
            // Parse the JSON directly to create ApexTypeImplementor instance
            return (ApexTypeImplementor) JSON.deserialize(jsonString, ApexTypeImplementor.class);
        }
        
        protected override List<ApexTypeImplementor> queryApexTypeImplementors(String interfaceName, String interfaceNamespace) {
            // Assert that the parameters match what was passed to the constructor
            System.assertEquals(this.testInterfaceName, interfaceName, 'Interface name should match constructor parameter');
            System.assertEquals(this.testInterfaceNamespace, interfaceNamespace, 'Interface namespace should match constructor parameter');            
            // Filter mock records based on the interface name and namespace being tested
            List<ApexTypeImplementor> filteredImplementors = new List<ApexTypeImplementor>();            
            for (ApexTypeImplementor impl : this.allMockImplementors) {
                // Match interface name exactly
                if (impl.InterfaceName == interfaceName) {
                    // Match namespace - both null/blank or both equal
                    if ((String.isBlank(impl.InterfaceNamespacePrefix) && String.isBlank(interfaceNamespace)) ||
                        (impl.InterfaceNamespacePrefix == interfaceNamespace)) {
                        filteredImplementors.add(impl);
                    }
                }
            }            
            return filteredImplementors;
        }
    }
}