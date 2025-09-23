public class DeveloperCalculator implements ICalculatorFunctions {
    public List<CalculatorButton> getButtons() {
        List<CalculatorButton> buttons = new List<CalculatorButton>();
        
        // Row 1: Parentheses, Bitwise operations, Hex digits, AC, Division
        buttons.add(new CalculatorButton('(', 'function', 'btn-function'));
        buttons.add(new CalculatorButton(')', 'function', 'btn-function'));
        buttons.add(new CalculatorButton('XOR', 'bitwise', 'btn-bitwise'));
        buttons.add(new CalculatorButton('D', 'hex', 'btn-number'));
        buttons.add(new CalculatorButton('E', 'hex', 'btn-number'));
        buttons.add(new CalculatorButton('F', 'hex', 'btn-number'));
        buttons.add(new CalculatorButton('AC', 'function', 'btn-function'));
        buttons.add(new CalculatorButton('÷', 'operator', 'btn-operator'));
        
        // Row 2: More bitwise operations, Hex digits, Multiplication
        buttons.add(new CalculatorButton('AND', 'bitwise', 'btn-bitwise'));
        buttons.add(new CalculatorButton('OR', 'bitwise', 'btn-bitwise'));
        buttons.add(new CalculatorButton('NOR', 'bitwise', 'btn-bitwise'));
        buttons.add(new CalculatorButton('A', 'hex', 'btn-number'));
        buttons.add(new CalculatorButton('B', 'hex', 'btn-number'));
        buttons.add(new CalculatorButton('C', 'hex', 'btn-number'));
        buttons.add(new CalculatorButton('×', 'operator', 'btn-operator'));
        
        // Row 3: NOT, Shifts, Numbers 7-9, Multiplication
        buttons.add(new CalculatorButton('NOT', 'bitwise', 'btn-bitwise'));
        buttons.add(new CalculatorButton('<<', 'shift', 'btn-advanced'));
        buttons.add(new CalculatorButton('>>', 'shift', 'btn-advanced'));
        buttons.add(new CalculatorButton('7', 'number', 'btn-number'));
        buttons.add(new CalculatorButton('8', 'number', 'btn-number'));
        buttons.add(new CalculatorButton('9', 'number', 'btn-number'));
        buttons.add(new CalculatorButton('×', 'operator', 'btn-operator'));
        
        // Row 4: NEG, Advanced shifts, Numbers 4-6, Subtraction
        buttons.add(new CalculatorButton('NEG', 'function', 'btn-advanced'));
        buttons.add(new CalculatorButton('X<<Y', 'shift', 'btn-advanced'));
        buttons.add(new CalculatorButton('X>>Y', 'shift', 'btn-advanced'));
        buttons.add(new CalculatorButton('4', 'number', 'btn-number'));
        buttons.add(new CalculatorButton('5', 'number', 'btn-number'));
        buttons.add(new CalculatorButton('6', 'number', 'btn-number'));
        buttons.add(new CalculatorButton('-', 'operator', 'btn-operator'));
        
        // Row 5: mod, Rotate operations, Numbers 1-3, Addition
        buttons.add(new CalculatorButton('mod', 'function', 'btn-advanced'));
        buttons.add(new CalculatorButton('RoL', 'rotate', 'btn-advanced'));
        buttons.add(new CalculatorButton('RoR', 'rotate', 'btn-advanced'));
        buttons.add(new CalculatorButton('1', 'number', 'btn-number'));
        buttons.add(new CalculatorButton('2', 'number', 'btn-number'));
        buttons.add(new CalculatorButton('3', 'number', 'btn-number'));
        buttons.add(new CalculatorButton('+', 'operator', 'btn-operator'));
        
        // Row 6: Calculator icon, Flip operations, 0, 00, Equals
        buttons.add(new CalculatorButton('calc', 'function', 'btn-function'));
        buttons.add(new CalculatorButton('flip₈', 'function', 'btn-advanced'));
        buttons.add(new CalculatorButton('flip₁₆', 'function', 'btn-advanced'));
        buttons.add(new CalculatorButton('FF', 'hex', 'btn-number'));
        buttons.add(new CalculatorButton('0', 'number', 'btn-number'));
        buttons.add(new CalculatorButton('00', 'number', 'btn-number'));
        buttons.add(new CalculatorButton('=', 'operator', 'btn-operator'));
        
        return buttons;
    }
}
