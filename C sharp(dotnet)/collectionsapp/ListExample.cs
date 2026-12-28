using System.Collections.Generic;





class ListExample
{
    public void displayList()
    {

        List<string> l1 = new List<string>();
        l1.Add("HTML");
        l1.Add("CSS");
        l1.Add("JS");
        l1.Add(".Net");
        l1.Add("SQL");
        l1.Add("ASP .Net Core");


        Console.WriteLine(l1[0]);
        // Console.WriteLine(l1[20]);
        Console.WriteLine(l1.Remove("HTML"));
        l1.RemoveAt(0);
        Console.WriteLine(l1.Contains("SQL"));
        Console.WriteLine(l1.Count);
        l1.RemoveRange(1, 2);

        foreach (string element in l1)
        {
            Console.WriteLine(element);
        }


        List<object> l2 = new List<object>();
        l2.Add(10);
        l2.Add(true);
        l2.Add('c');
        l2.Add("java");


        foreach (object element in l2)
        {
            Console.WriteLine(element);
        }
    }
}