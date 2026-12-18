import { Component } from '@angular/core';
import { Treading } from './../../directives/treanding';

@Component({
  imports: [Treading],
  selector: 'app-movies',
  styleUrl: './movies.css',
  templateUrl: './movies.html',
})
export class Movies {
  moviesData = [
    { name: "A", ratings: 5 },
    { name: "B", ratings: 8 },
    { name: "C", ratings: 9 },
  ]
}
