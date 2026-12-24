

namespace Company.model
{
    public class Employee
    {
        int EmpId;
        string empName;
        double salary;

        public Employee(int empId, string empName, double salary)
        {
            EmpId = empId;
            this.empName = empName;
            this.salary = salary;
        }

        internal void display()
        {
            Console.WriteLine("This Employee Model");
            Console.WriteLine($"ID: {EmpId}  , Name: {empName}, salary:{salary}");

        }
    }
}