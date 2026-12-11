// 
// import { callUsers } from "./model/Users.js";
// import { Product } from "./model/Products.js";
// 
// let user=callUsers({name:"sai",phoneNo:9874561230,age:25,email:"sai@gmail.com"})
// console.log(user);
// 
// 
// class Display extends Product{
//    static callProductProperties(){
//        let p1= new Product({name:"laptop", brand:"Hp",price:5200});
//        console.log(p1.getProducts());
//        p1.productDetails.name="Mobile"
//        p1.productDetails.brand="One Plus";
//        
//        console.log( "Updated Product Name :",p1.getProducts());
//     }
// 
// }
// 
// 
// Display.callProductProperties();
// import { College } from "./decorator/College.js";
// 
// new College()
import { Employee } from "./decorator/AuthUser.js";
let emp1 = new Employee();
emp1.login("admin@gmail.com", "admin@123");
emp1.login("user@gmail.com", "user@123");
//ES -6 
// 
// let arr=[10,20,30,40]
// let arr1=[40,50,60,70];
// let arr2=[...arr,...arr1,"HELLO",true, null, ...arr];
// 
// console.log(arr2);
//# sourceMappingURL=main.js.map