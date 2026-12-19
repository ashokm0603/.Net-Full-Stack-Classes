import { Component, EventEmitter, Output } from '@angular/core';
import { FormsModule } from '@angular/forms';

@Component({
  imports: [FormsModule],
  selector: 'app-forms-child',
  styleUrl: './forms-child.css',
  templateUrl: './forms-child.html',
})
export class FormsChild {
  firstName=""
  lastName=""

  @Output() formData=new EventEmitter<any>();

  handleSubmit(){
    this.formData.emit({ fName:this.firstName, lName:this.lastName})
  }
}
