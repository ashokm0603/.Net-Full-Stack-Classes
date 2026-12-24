
using Company.model;


//handle custom exception
CheckVoterEligibility a1=new CheckVoterEligibility();
a1.checkAge(20);

try
{
    a1.checkAge(5);
}
catch (AgeInValidException )
{
    Console.WriteLine("Age not Found Exception Handled");
}


//exceptions handing
try
{
    Console.WriteLine("Enter Any Number");
    int.TryParse(Console.ReadLine(), out int number);
    int num = 10 / number;
    Console.WriteLine(num);
}
catch (DivideByZeroException e)
{
    Console.WriteLine($"Handled :{e.StackTrace}");
}




//tuple 
var student = (101, "rahul", 85.5, 101);
Console.WriteLine(student);

//names tuples 
var cDetails = (id: 100, name: "VIT", address: "AP");
Console.WriteLine(cDetails.id);
cDetails.id = 250;
Console.WriteLine(cDetails.id);
Console.WriteLine(cDetails.name);
Console.WriteLine(cDetails.address);


//tuple returning multiple types
static (int, int, string, bool) Calculate(int a, int b)
{
    int sum = a + b;
    int product = a * b;
    string sent = "Result";
    bool value = true;

    return (sum, product, sent, value);
}
Console.WriteLine(Calculate(10, 20));



//struct calling 
Point pt1 = new Point(102, 521);
Point pt2 = pt1;
pt2.X = 520;  //value change with Struct reference

pt1.Display();
pt2.Display();//x value changed to 520
pt1.Display();

//demo1 calling
Demo1 d1 = new Demo1("sai", 20);
Demo1 d2 = d1;
d2.name = "Ravi Kumar"; //value not change with same reference
d1.Display();
d2.Display();




//record calling
Bank b1 = new Bank("SBI", 78945621230, "guntur");
Console.WriteLine(b1.name);
Console.WriteLine(b1.accountNo);
Console.WriteLine(b1.branch);

//early binding calling
User.displayDetails();
User.displayDetails("sai", 62);
User.displayDetails("Ravi");


//calling binding calling
WhatsappNewVersion v1 = new WhatsappNewVersion();
v1.features();
WhatsappOldVersion v2 = new WhatsappOldVersion();
v1.features();


Student s1 = new Student("raghu", "raghu@gmail.com", 25);
s1.display();
s1.Study();
Student s2 = new Student("kumar", "kumar@gmail.com", 35);
s2.display();
s2.Study();

Staff st1 = new Staff("modhi", "modhi@gmail.com", 20);
st1.display();
st1.teach();
st1.evaluate();



College c1 = new College();
c1.testMethod();
Console.WriteLine(College.uName);
Console.WriteLine(College.address);





Employee emp1 = new Employee(empName: "kumar", empId: 101, salary: 6520.2);
emp1.display();






Child ch1 = new Child(25, "roja");
ch1.display("Bangalore");
ch1.display("Vijayawada");




UpiPayment p1 = new UpiPayment();
p1.pay(2566);
interface IPayment
{
    void pay(double amount);
}
class UpiPayment : IPayment
{
    public void pay(double amount)
    {

        Console.WriteLine($"Amount :{amount}");
    }

}


class Parent
{
    public int age;
    public string name;
    public Parent(int age, string name)
    {
        this.age = age;
        this.name = name;
    }
    public virtual void display(string address)
    {
        Console.WriteLine($"Parent Class Method");
        Console.WriteLine($"Name :{name}, age:{age} Address: {address}");
    }
}

class Child : Parent
{
    public Child(int a, string n) : base(a, n) { }

    public override void display(string address)
    {
        base.display(address);
        Console.WriteLine("Parent Class method implemented");
    }

}




class Account
{
    public required string AccountHolderName;
    private double balance;
    protected int accountNumber;
    internal required string branch;
    protected required internal string bankName;
    private protected string? accountType;
}