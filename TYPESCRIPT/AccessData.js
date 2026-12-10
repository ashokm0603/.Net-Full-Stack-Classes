"use strict";
Object.defineProperty(exports, "__esModule", { value: true });
const CName = require("TYPESCRIPT");
class Display extends CName.CityDetails.City {
    constructor(name, state) {
        super(name, state);
        this.name = name;
        this.state = state;
    }
    displayCity() {
        let c1 = new Display("Vijayawada", "AP");
        console.log(c1.name);
        console.log(c1.state);
    }
}
new Display("vijayawada", "AP").displayCity();
CName.CityDetails.country = "India";
console.log(CName.CityDetails.country);
//# sourceMappingURL=AccessData.js.map