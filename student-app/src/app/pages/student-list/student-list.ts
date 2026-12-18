import { Component } from '@angular/core';
import { students } from '../../model/students-model';
import { StudentType } from '../../types/student-types';
import { CommonModule } from '@angular/common';
import { HidenoPipe } from '../../pipes/hide-phone-no/hideno-pipe';

@Component({
  imports: [CommonModule,HidenoPipe],
  selector: 'app-student-list',
  styleUrl: './student-list.css',
  templateUrl: './student-list.html',
})
export class StudentList {
  allStudent:StudentType[]=students;
}
