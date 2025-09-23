public with sharing class CalculatorController {
    @AuraEnabled(cacheable=true)
    public static List<CalculatorButton> getCalculatorButtons(String usage) {
        try {
            // Always start with basic calculator buttons
            List<CalculatorButton> buttons = getBasicButtons();            
            // If usage is specified, add additional buttons from the interface implementation
            if (String.isNotBlank(usage)) {
                // Use Type.forName to dynamically instantiate the calculator class
                Type calculatorType = Type.forName(usage);
                ICalculatorFunctions calculator = (ICalculatorFunctions) calculatorType.newInstance();            
                // Add additional buttons from the interface implementation
                List<CalculatorButton> additionalButtons = calculator.getButtons();
                buttons.addAll(additionalButtons);
            }            
            return buttons;
        } catch (Exception e) {
            throw new AuraHandledException('Error getting calculator buttons: ' + e.getMessage());
        }
    }
    
    private static List<CalculatorButton> getBasicButtons() {
        List<CalculatorButton> buttons = new List<CalculatorButton>();        
        // Row 1: Functions and Division
        buttons.add(new CalculatorButton('AC', 'function', 'btn-function'));
        buttons.add(new CalculatorButton('+/-', 'function', 'btn-function'));
        buttons.add(new CalculatorButton('%', 'function', 'btn-function'));
        buttons.add(new CalculatorButton('÷', 'operator', 'btn-operator'));        
        // Row 2: 7, 8, 9, Multiplication
        buttons.add(new CalculatorButton('7', 'number', 'btn-number'));
        buttons.add(new CalculatorButton('8', 'number', 'btn-number'));
        buttons.add(new CalculatorButton('9', 'number', 'btn-number'));
        buttons.add(new CalculatorButton('×', 'operator', 'btn-operator'));        
        // Row 3: 4, 5, 6, Subtraction
        buttons.add(new CalculatorButton('4', 'number', 'btn-number'));
        buttons.add(new CalculatorButton('5', 'number', 'btn-number'));
        buttons.add(new CalculatorButton('6', 'number', 'btn-number'));
        buttons.add(new CalculatorButton('-', 'operator', 'btn-operator'));
        // Row 4: 1, 2, 3, Addition
        buttons.add(new CalculatorButton('1', 'number', 'btn-number'));
        buttons.add(new CalculatorButton('2', 'number', 'btn-number'));
        buttons.add(new CalculatorButton('3', 'number', 'btn-number'));
        buttons.add(new CalculatorButton('+', 'operator', 'btn-operator'));        
        // Row 5: 0, Decimal, Equals
        buttons.add(new CalculatorButton('0', 'number', 'btn-number btn-zero'));
        buttons.add(new CalculatorButton('.', 'number', 'btn-number'));
        buttons.add(new CalculatorButton('=', 'operator', 'btn-operator btn-equals'));        
        return buttons;
    }
}
