import { LightningElement } from 'lwc';

export default class DynamicLwc extends LightningElement {

    text = "";
    handleChange(event) {
        this.text = event.target.value;
    }
}