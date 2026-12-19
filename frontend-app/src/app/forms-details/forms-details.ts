import { Component } from '@angular/core';
import { FormsChild } from '../forms-child/forms-child';

@Component({
  imports: [FormsChild],
  selector: 'app-forms-details',
  styleUrl: './forms-details.css',
  templateUrl: './forms-details.html',
})
export class FormsDetails {
  firstName = "";
  latsName = "";

  
  receivedChildData(data: any) {
    this.firstName = data.fName;
    this.latsName = data.lName;
  }
}
