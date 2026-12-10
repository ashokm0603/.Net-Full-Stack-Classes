"use strict";
//Generics in functions
function addition(a, b, c) {
    return [a, b, c];
}
console.log(addition(50, "sai", "sai@gmail.com"));
console.log(addition(false, null, undefined));
//Generics in Arrays 
function Arrays(arr) {
    return arr;
}
console.log(Arrays([10, 20, 30, 40, 50]));
console.log(Arrays([10, true, { name: "ravi" }, "typescript"]));
//Generics in Class 
class List {
    data;
    list;
    constructor(data) {
        this.list = [];
        this.data = data;
    }
    pushElement(data) {
        this.list.push(data);
    }
    getElements() {
        return this.list;
    }
}
let l1 = new List(10);
l1.pushElement(20);
l1.pushElement(50);
l1.pushElement(30);
l1.pushElement(50);
console.log(l1.getElements());
let l2 = new List("hello");
l2.pushElement("html");
l2.pushElement("css");
console.log(l2.getElements());
