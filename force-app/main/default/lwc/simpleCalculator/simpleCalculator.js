import { LightningElement,track } from 'lwc';

export default class SimpleCalculator extends LightningElement {


    @track currentResult;
    firstNumber;
    secondNumber;
    @track previousResult  = [];
    @track showPrevious  = false;;
    handlerOldResult(event){
        this.showPrevious = event.target.checked;
    }
    numberChangeHandler(event){
        if(event.target.name == 'firstNumber'){
            this.firstNumber=event.target.value;
        }else if(event.target.name == 'secondNumber'){        
            this.secondNumber=event.target.value;
        }
    }

    addHandler(){
        const firstN=parseInt(this.firstNumber);
        const secondN=parseInt(this.secondNumber);
        //this.currentResult = 'Result of ' + firstN + ' and ' + secondN + ' is ' + (firstN + secondN);//also work

        this.currentResult = `Result of ${firstN} + ${secondN} is ${firstN+secondN}`;//also works
        this.previousResult.push(this.currentResult);
    }
    subtractHandler(){
        const firstN=parseInt(this.firstNumber); 
        const secondN=parseInt(this.secondNumber);
        //this.currentResult = 'Result of ' + firstN + ' and ' + secondN + ' is ' + (firstN + secondN);//also work

        this.currentResult = `Result of ${firstN} - ${secondN} is ${firstN - secondN}`;//also works
        this.previousResult.push(this.currentResult);
    }
    multiplyHandler(){
        const firstN=parseInt(this.firstNumber);
        const secondN=parseInt(this.secondNumber);
        //this.currentResult = 'Result of ' + firstN + ' and ' + secondN + ' is ' + (firstN + secondN);//also work

        this.currentResult = `Result of ${firstN} * ${secondN} is ${firstN * secondN}`;//also works
        this.previousResult.push(this.currentResult);
    }
    divideHandler(){
        
        const firstN=parseInt(this.firstNumber);
        const secondN=parseInt(this.secondNumber);
        //this.currentResult = 'Result of ' + firstN + ' and ' + secondN + ' is ' + (firstN + secondN);//also work
        if(secondN != 0){
        this.currentResult = `Result of ${firstN} / ${secondN} is ${firstN / secondN}`;//also works
        this.previousResult.push(this.currentResult);
        }else{

            this.currentResult = 'Cannot divide by zero';
        }
    }

    
}