public class ScientificCalculator implements ICalculatorFunctions {
    public List<CalculatorButton> getButtons() {
        List<CalculatorButton> buttons = new List<CalculatorButton>();
        
        // Row 1: Memory functions, AC, +/-, %, Division
        buttons.add(new CalculatorButton('(', 'function', 'btn-function'));
        buttons.add(new CalculatorButton(')', 'function', 'btn-function'));
        buttons.add(new CalculatorButton('mc', 'memory', 'btn-memory'));
        buttons.add(new CalculatorButton('m+', 'memory', 'btn-memory'));
        buttons.add(new CalculatorButton('m-', 'memory', 'btn-memory'));
        buttons.add(new CalculatorButton('mr', 'memory', 'btn-memory'));
        buttons.add(new CalculatorButton('AC', 'function', 'btn-function'));
        buttons.add(new CalculatorButton('+/-', 'function', 'btn-function'));
        buttons.add(new CalculatorButton('%', 'function', 'btn-function'));
        buttons.add(new CalculatorButton('÷', 'operator', 'btn-operator'));
        
        // Row 2: 2nd, Powers, Numbers 7-9, Multiplication
        buttons.add(new CalculatorButton('2nd', 'function', 'btn-function'));
        buttons.add(new CalculatorButton('x²', 'power', 'btn-advanced'));
        buttons.add(new CalculatorButton('x³', 'power', 'btn-advanced'));
        buttons.add(new CalculatorButton('xʸ', 'power', 'btn-advanced'));
        buttons.add(new CalculatorButton('yˣ', 'power', 'btn-advanced'));
        buttons.add(new CalculatorButton('2ˣ', 'power', 'btn-advanced'));
        buttons.add(new CalculatorButton('7', 'number', 'btn-number'));
        buttons.add(new CalculatorButton('8', 'number', 'btn-number'));
        buttons.add(new CalculatorButton('9', 'number', 'btn-number'));
        buttons.add(new CalculatorButton('×', 'operator', 'btn-operator'));
        
        // Row 3: Roots, Logarithms, Numbers 4-6, Subtraction
        buttons.add(new CalculatorButton('1/x', 'function', 'btn-advanced'));
        buttons.add(new CalculatorButton('²√x', 'root', 'btn-advanced'));
        buttons.add(new CalculatorButton('³√x', 'root', 'btn-advanced'));
        buttons.add(new CalculatorButton('ʸ√x', 'root', 'btn-advanced'));
        buttons.add(new CalculatorButton('logy', 'log', 'btn-advanced'));
        buttons.add(new CalculatorButton('log₂', 'log', 'btn-advanced'));
        buttons.add(new CalculatorButton('4', 'number', 'btn-number'));
        buttons.add(new CalculatorButton('5', 'number', 'btn-number'));
        buttons.add(new CalculatorButton('6', 'number', 'btn-number'));
        buttons.add(new CalculatorButton('-', 'operator', 'btn-operator'));
        
        // Row 4: Factorial, Inverse Trig, Constants, Numbers 1-3, Addition
        buttons.add(new CalculatorButton('x!', 'function', 'btn-advanced'));
        buttons.add(new CalculatorButton('sin⁻¹', 'trig', 'btn-trig'));
        buttons.add(new CalculatorButton('cos⁻¹', 'trig', 'btn-trig'));
        buttons.add(new CalculatorButton('tan⁻¹', 'trig', 'btn-trig'));
        buttons.add(new CalculatorButton('e', 'constant', 'btn-advanced'));
        buttons.add(new CalculatorButton('EE', 'function', 'btn-advanced'));
        buttons.add(new CalculatorButton('1', 'number', 'btn-number'));
        buttons.add(new CalculatorButton('2', 'number', 'btn-number'));
        buttons.add(new CalculatorButton('3', 'number', 'btn-number'));
        buttons.add(new CalculatorButton('+', 'operator', 'btn-operator'));
        
        // Row 5: Hyperbolic Trig, Pi, Random, 0, ., Equals
        buttons.add(new CalculatorButton('calc', 'function', 'btn-function'));
        buttons.add(new CalculatorButton('sinh⁻¹', 'trig', 'btn-trig'));
        buttons.add(new CalculatorButton('cosh⁻¹', 'trig', 'btn-trig'));
        buttons.add(new CalculatorButton('tanh⁻¹', 'trig', 'btn-trig'));
        buttons.add(new CalculatorButton('π', 'constant', 'btn-advanced'));
        buttons.add(new CalculatorButton('Rad', 'function', 'btn-function'));
        buttons.add(new CalculatorButton('Rand', 'function', 'btn-function'));
        buttons.add(new CalculatorButton('0', 'number', 'btn-number'));
        buttons.add(new CalculatorButton('.', 'number', 'btn-number'));
        buttons.add(new CalculatorButton('=', 'operator', 'btn-operator'));
        
        return buttons;
    }
}
