import { Component, OnInit, inject } from '@angular/core';
import { Recipes } from '../../services/recipes';
@Component({
  imports: [],
  selector: 'app-recipes-page',
  styleUrl: './recipes-page.css',
  templateUrl: './recipes-page.html',
  providers:[Recipes]
})
export class RecipesPage implements OnInit {

  private recipes = inject(Recipes);// DI using inject() function

  ngOnInit() {
    this.recipes.getRecipes().subscribe({
      next: (res) => {
        console.log(res);
      },
      error: (err) => {
        console.log(err);
      }
    })
  }
}
