import { LightningElement,wire ,track} from 'lwc';
import getAccounts from '@salesforce/apex/GetRecordDataController.getAccounts'
export default class GetDataDisplayData extends LightningElement {
    @track columns=[{label : 'Name',fieldName:'Name'},{label: 'Id',fieldName:'Id'}]
@track accountList;


   @wire (getAccounts) wiredAccounts({data,error}){
        if(data){
            console.log('data---'+data);
        }
        else if(error){
            console.log('errr---'+error);
        }
    }

}