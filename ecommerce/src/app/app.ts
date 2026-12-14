import { Component, signal } from '@angular/core';
import { Count } from './count/count';
@Component({
  imports: [Count],
  selector: 'main-component',
  styleUrl: './app.css',
  templateUrl: './app.html',
})
export class App {
  protected readonly title = signal('ecommerce');
}
