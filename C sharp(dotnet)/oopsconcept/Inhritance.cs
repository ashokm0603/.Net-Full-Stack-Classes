interface Demo
{
    void testMethod();
}

interface University
{
 public static string? uName;
 public static string? address;

}

class College:University,Demo
{
 public static string uName;
 public static string address;
    
    static College(){
        uName="SRGEC";
        address="Gudivada";
    }

    public void testMethod()
    {
        Console.WriteLine("This is test Method");
    }
}
