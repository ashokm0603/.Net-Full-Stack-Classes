import { Component } from '@angular/core';
import { Students } from './pages/students/students';
import { StudentList } from './pages/student-list/student-list';
import { EmployeeList } from './pages/employee-list/employee-list';
import { Movies } from './pages/movies/movies';
import { Users } from './pages/users/users';
import { Products } from './pages/products/products';
import { RecipesPage } from './pages/recipes-page/recipes-page';

@Component({
  imports:[
    // Students,
    // StudentList,
    // EmployeeList,
    // Movies,
    // Users
    Products,
    RecipesPage
  ],
  selector: "app-root",
  templateUrl:"./app.html",
  styleUrl:"./app.css"
})
export class App {
    name="Home"
}
