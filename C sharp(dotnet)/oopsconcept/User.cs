class Person
{
    private string? name;
    public string Name
    {
        get
        {
            return name;
        }
    }
    public string? email;
    public int age;

    public Person(string? name, string? email, int age)
    {
        this.name = name;
        this.email = email;
        this.age = age;
    }

    public void display()
    {
        Console.WriteLine($"Name:{name}, Email:{email}, Age:{age}");
    }
}


class Student : Person
{
    public Student(string? name, string? email, int age) : base(name, email, age)
    {
    }
    public void Study()
    {
        Console.WriteLine($"{Name} is Studying....");
    }
    public void WriteExam()
    {

        Console.WriteLine($"{Name} is Writing Exam....");
    }
}

class Staff : Person
{
    public Staff(string? name, string? email, int age) : base(name, email, age)
    {
    }

    public void teach()
    {

        Console.WriteLine($"{Name} is Teaching DotNet....");
    }
    public void evaluate()
    {
        Console.WriteLine($"{Name} is evaluate exam papers....");
        
    }

}