import { Component } from '@angular/core';
// import { EmailDetails } from './email-details/email-details';
// import { StudentRegisterForm } from './student-register-form/student-register-form';
import { ReactiveLoginForm } from './reactive-login-form/reactive-login-form';
@Component({
  imports: [ReactiveLoginForm],
  selector: 'app-root',
  styleUrl: './app.css',
  templateUrl: './app.html',
})
export class App {
  isDisplayValue=true;

  inputValue="Enter values";

  clickHandler(e:any){
    console.log(e);
  }
}
