public class CalculatorButton {
    @AuraEnabled
    public String label { get; set; }
    
    @AuraEnabled
    public String type { get; set; }
    
    @AuraEnabled
    public String cssClass { get; set; }
    
    public CalculatorButton(String label, String type, String cssClass) {
        this.label = label;
        this.type = type;
        this.cssClass = cssClass;
    }
}
