
function university(arg:Function) {
    console.log("university decorator called");
}
@university
export class College {
    constructor() {
        console.log("College Object Created ..");
    }
}