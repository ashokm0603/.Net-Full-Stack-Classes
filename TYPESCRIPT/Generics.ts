
//Generics in functions
function addition<M, N, O>(a: M, b: N, c: O): M | any {

    return [a, b, c];
}

console.log(addition<number, string, string>(50, "sai", "sai@gmail.com"));
console.log(addition<boolean, null, undefined>(false, null, undefined));

//Generics in Arrays 
function Arrays<T>(arr: T[]): T[] {
    return arr;
}
console.log(Arrays<number>([10, 20, 30, 40, 50]));
console.log(Arrays<any>([10, true, { name: "ravi" }, "typescript"]));

//Generics in Class 

class List<T> {
    data: T;
    list: T[];
    constructor(data:T) {
        this.list = [];
        this.data = data;
    }

    public pushElement(data: T) {
        this.list.push(data)
    }
    getElements(): T[]  {
        return this.list;
    }
}

let l1:List<number> = new List<number>(10);
l1.pushElement(20);
l1.pushElement(50);
l1.pushElement(30);
l1.pushElement(50);

console.log(l1.getElements());

let l2=new List<string>("hello")
l2.pushElement("html")
l2.pushElement("css")

console.log(l2.getElements());



