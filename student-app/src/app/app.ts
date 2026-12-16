import { Component } from '@angular/core';
import { Students } from './pages/students/students';

@Component({
  imports:[Students],
  selector: "app-root",
  templateUrl:"./app.html",
  styleUrl:"./app.css"
})
export class App {
    name="Home"
}
