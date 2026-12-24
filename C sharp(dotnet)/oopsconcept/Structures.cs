
class Demo1
{
    public string name;
    public int age;

    public Demo1(string name, int age)
    {
        this.name = name;
        this.age = age;
    }

    public void Display()
    {
        Console.WriteLine($"{name},{age}");
    }
}


struct Point
{
    public int X;
    public int Y;

    public Point(int x, int y)
    {
        X = x;
        Y = y;
    }
    public void Display()
    {
        Console.WriteLine($"{X},{Y}");
    }
}