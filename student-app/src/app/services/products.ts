import { Injectable } from '@angular/core';


@Injectable({
  providedIn: "root"
})
export class ProductService {
  private data = {
    name: "laptop",
    price: 52200,
    brand: "HP"
  }
  getProduct() {
    return this.data;
  }
}
