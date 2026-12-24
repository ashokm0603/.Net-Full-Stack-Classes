//early binding 

class User
{
    public static void displayDetails()
    {
        Console.WriteLine("Displaying Details");
    }
    public static void displayDetails(string name)
    {
        Console.WriteLine($"Displaying Name :{name}");
    }
    public static void displayDetails(string name, int age)
    {
        Console.WriteLine($"Displaying Name :{name} and Age{age}");
    }
}

//late binding 
class WhatsappOldVersion
{
    public virtual void features()
    {
        Console.WriteLine("Whatsapp old version features");
    }
}
class WhatsappNewVersion : WhatsappOldVersion
{
    public override void features()
    {
        Console.WriteLine("Whatsapp new version features");

    }

}
