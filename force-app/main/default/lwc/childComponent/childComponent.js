import { LightningElement ,api  } from 'lwc';

export default class ChildComponent extends LightningElement {

    // Create a property called greetingMessage and assign a default value
   @api greetingMessage ;
}