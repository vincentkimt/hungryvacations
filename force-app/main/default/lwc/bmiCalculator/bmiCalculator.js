import { LightningElement } from 'lwc';

export default class BmiCalculator extends LightningElement {

    cardTitle="BMI Calculator";
    height;
    weight;
    bmiValue;
    changePrivatePropertyHandler(){
        this.cardTitle="title changed";
        console.log('title changed',this.cardTitle);
    }

    weightChange(event){
        this.weight=parseFloat(event.target.value);

    }
    
    heightChange(event){
        this.height=parseFloat(event.target.value);
        
    }
    calculateBMI(){
        
        this.bmiValue=this.weight/(this.height*this.height);
    }
}