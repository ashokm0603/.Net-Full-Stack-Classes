import { Component } from '@angular/core';
import { EmployeeType } from '../../types/employee-types';
import { employees } from '../../model/employee-model';
import { CommonModule, CurrencyPipe, DatePipe, LowerCasePipe, UpperCasePipe } from '@angular/common';
import { HighLight } from '../../directives/high-light/high-light';
import { ReversePipe } from '../../pipes/reverse/reverse-pipe';
import { ConcatPipe } from '../../pipes/concat/concat-pipe';

@Component({
  imports: [
    ConcatPipe,
    ReversePipe,
    CommonModule,
    HighLight,
    DatePipe,
    LowerCasePipe,
    UpperCasePipe,
    CurrencyPipe],
  selector: 'app-employee-list',
  styleUrl: './employee-list.css',
  templateUrl: './employee-list.html',
})
export class EmployeeList {

  courseName="Java Script"

  title = "DashBoard"
  allEmployees: EmployeeType[] = employees;
  isDisplay: boolean = false;


  salary = 85000;
  day = new Date();
  name = "Reddy";
  skills = ["html", "css", "js", "angular"]
  address={
    city:"vijayawada",
    zipCode:562104
  }




  role = "user"
  changeStylings() {
    this.isDisplay = this.isDisplay ? false : true;
  }
}
