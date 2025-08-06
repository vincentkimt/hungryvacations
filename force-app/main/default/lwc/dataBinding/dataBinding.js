import { LightningElement,track } from 'lwc';

export default class DataBinding extends LightningElement {
    @track dynamicMsg;//dynamically pushes value changes of this field to HTML

    greentingHandler(event){
        this.dynamicMsg=event.target.value;
    }
}