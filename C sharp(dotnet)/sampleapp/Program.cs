using System;
using dataTypesExample;
namespace sampleapp
{
    class Program
    {
        static void Main(string[] args)
        {

            DataTypes d1 = new dataTypesExample.DataTypes();
            d1.displayAllTypes();

            Console.WriteLine("Hey Hi EveryOne");

            int a = 10;

            Console.WriteLine(a + "" + true);

            Console.WriteLine(['c', 'a', 'v'], 2, 1);
            Console.Write(true + "\n");

            Console.WriteLine("Enter Your Name");

            string name = Console.ReadLine();
            Console.WriteLine(name);
            Console.WriteLine("Enter Your age");

            int age = int.Parse(Console.ReadLine());
            Console.WriteLine(age);

        }
    }
}