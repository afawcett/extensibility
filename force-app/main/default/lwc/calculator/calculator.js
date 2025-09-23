import { LightningElement, api } from 'lwc';
import getCalculatorButtons from '@salesforce/apex/CalculatorController.getCalculatorButtons';

export default class Calculator extends LightningElement {
    @api usage; // Will be set to class name like 'DeveloperCalculator' or 'ScientificCalculator'
    
    display = '0';
    buttons = [];
    
    connectedCallback() {
        this.loadButtons();
    }
    
    async loadButtons() {
        try {
            // Call Apex method to get buttons based on usage
            const result = await getCalculatorButtons({ usage: this.usage });
            this.buttons = result;
        } catch (error) {
            console.error('Error loading calculator buttons:', error);
            this.buttons = [];
        }
    }
    
    handleButtonClick(event) {
        const buttonLabel = event.target.dataset.label;
        console.log('Button clicked:', buttonLabel);
        // For now, just update display - no actual calculation logic
        this.display = buttonLabel;
    }
}
