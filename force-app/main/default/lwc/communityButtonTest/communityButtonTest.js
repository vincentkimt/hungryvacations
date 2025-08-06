import { LightningElement,api } from 'lwc';
export default class CommunityButtonTest extends LightningElement {
@api buttonText;

handleClick(){
    console.log('button clicked');
}


}