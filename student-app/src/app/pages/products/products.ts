import { Component, OnInit } from '@angular/core';
import { ProductService } from '../../services/products';

@Component({
  imports: [],
  selector: 'app-products',
  styleUrl: './products.css',
  templateUrl: './products.html',
})
export class Products implements OnInit {
  constructor(private d: ProductService) { }
  ngOnInit(): void {
     console.log(this.d.getProduct());
  }

}
