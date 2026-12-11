// import {User} from "./decorator/Login.js"
// 
// 
// let u1=new User()
// u1.login()
let student = {};
Object.defineProperty(student, "name", { value: "Reddy", enumerable: true, configurable: true });
Object.defineProperty(student, "role", { value: "developer", enumerable: true });
console.log(Object.keys(student));
console.log(student);
delete student.name;
console.log(student);
export {};
//# sourceMappingURL=app.js.map