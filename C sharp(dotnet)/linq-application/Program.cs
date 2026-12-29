int[] arr = { 10, 20, 30, 40, 50, 60 };
var result = from n in arr
             where n > 15
             select n;
foreach (var item in result)
{
    Console.Write($"{item} ");
}
Console.WriteLine("\n -------Method Syntax----------\n");
int[] arr1 = { 1, 2, 3, 4, 5, 50, 213, 54, 3, 233 };
var result1 = arr1.Where(n => n > 15);

foreach (var item in result1)
{
    Console.Write($"{item} ");
}

Console.Write("\n");
List<int> ls = new() { 10, 20, 40, 50, 80 };
List<int> res1 = ls.Where(n => n >= 20 && n <= 50).ToList();

Console.WriteLine(string.Join(",", res1));


var res2 = arr.Where(x => x >= 20 && x <= 10000).Select(n => n * n);
Console.WriteLine(string.Join(",", res2));




int[] numbers = { 10, 20, 03, 40, 50 };
Console.WriteLine(numbers.Sum());
Console.WriteLine(numbers.Count());
Console.WriteLine(numbers.Average());
Console.WriteLine(numbers.Min());
Console.WriteLine(numbers.Max());



List<Movie> movies = new List<Movie>()
{
    new Movie{ActorsDetails=new Actors{ActorName="A",CoActorName="B"},Title="Reality", Rating=9.5, Genre="Drama"},
    new Movie{ActorsDetails=new Actors{ActorName="B",CoActorName="C"},Title="RRR", Rating=8.5, Genre="Action"},
    new Movie{ActorsDetails=new Actors{ActorName="A",CoActorName="B"},Title="bahubali", Rating=9.9, Genre="Action"},
    new Movie{ActorsDetails=new Actors{ActorName="A",CoActorName="B"},Title="King", Rating=7.5, Genre="Action"},
    new Movie{ActorsDetails=new Actors{ActorName="A",CoActorName="B"},Title="AOT", Rating=10, Genre="Drama"},
    new Movie{ActorsDetails=new Actors{ActorName="A",CoActorName="B"},Title="Bass", Rating=5.5, Genre="Comedy"},
};

var res4=movies.Where(m => m.Rating > 8).OrderByDescending(m => m.Rating).SelectMany(m => m.Title);


Console.WriteLine(string.Join(",",res4));