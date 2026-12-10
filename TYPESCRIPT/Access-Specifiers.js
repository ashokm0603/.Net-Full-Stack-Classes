"use strict";
Object.defineProperty(exports, "__esModule", { value: true });
class College {
    constructor(name, location) {
        this.name = name;
        this.location = location;
    }
    static createObject(name, loc) {
        if (this.count < 1) {
            this.c2 = new College(name, loc);
            this.count++;
            return this.c2;
        }
        else {
            console.log("failed to create Object limit reached");
            return undefined;
        }
    }
}
College.count = 0;
let obj1 = College.createObject("RVIT", "Guntur");
console.log(obj1);
let obj2 = College.createObject("RVIT", "Guntur");
console.log(obj2);
//# sourceMappingURL=Access-Specifiers.js.map