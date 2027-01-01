using System.Text;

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

var res4 = movies.Where(m => m.Rating > 8).OrderByDescending(m => m.Rating).SelectMany(m => m.Title);


Console.WriteLine(string.Join(",", res4));




List<int> no = new() { 10, 20, 30, 40, 50, 60 };
var res5 = no.Where(x => x > 30).ToList();
no.Add(600);
no.Add(55);

Console.WriteLine(string.Join(",", res5));



void DownloadFile()
{
    Console.WriteLine("Downloading Stated");
    for (int i = 0; i <= 20; i++)
    {
        // await Task.Delay(5000);
        Thread.Sleep(2000);
        Console.WriteLine(i);
    }
    Console.WriteLine("Download Completed");
}

// DownloadFile();
Console.WriteLine("Performing other operations");






var groups = movies.GroupBy(m => m.Genre);
foreach (var items in groups)
{
    Console.WriteLine($"{items.Key}");
    foreach (var movie in items)
    {
        Console.WriteLine("       " + movie.Title);
    }
}



var res6 = movies
            .GroupBy(m => m.Genre)
            .Select(g => new
            {
                Genre = g.Key,
                TotalMovies = g.Count(),
                MaxRatings = g.Max(x=>x.Rating)
            });

foreach (var item in res6)
{
    Console.WriteLine($"{item.Genre}- {item.TotalMovies}- {item.MaxRatings}");
}

int[] arr2={10,20,30,4,20,10,60,50,10,60,80};

var res7=arr2.GroupBy(m=>m).Select(x=>new{TotalCount=x.Count() ,No=x.Key }).ToList();
foreach (var item in res7)
{
 Console.WriteLine($"{item.No}-{item.TotalCount}"  );   
}



var movieRating=movies.FirstOrDefault(x=>x.Rating>10);

Console.WriteLine($"{movieRating?.Rating}-{movieRating?.Title?? "Movie Not Found"}");


 bool res8=movies.Any(m=>m.Rating>0);
 Console.WriteLine(res8); 
 bool res9=movies.All(m=>m.Rating>5);
 Console.WriteLine(res9); 

 int[] arr4={1,2,3,4,5,1,21,5,21,4};

 var uniqueElements=arr4.Distinct();
Console.WriteLine(string.Join(",",uniqueElements));
 var uniqueElementsOnCondition=arr4.DistinctBy(m=>m<5==true);
Console.WriteLine(string.Join(",",uniqueElementsOnCondition));


int pageNo=2;
int PageSize=2;

int[] arr8={1,2,3,4,5,6,7,8};

var paginationElements=arr8.Skip((pageNo-1)*PageSize).Take(PageSize).ToList();

Console.WriteLine(string.Join(",",paginationElements));



// file handing
Console.WriteLine(Directory.Exists(@"C:\Users\Ashok Reddy\Desktop\.Net Full Stack\CSS"));

Directory.CreateDirectory(@"C:\Users\Ashok Reddy\Desktop\.Net Full Stack\C sharp(dotnet)\linq-application\dotnetCreateFolder");

using FileStream streamPdf=new FileStream(@"C:\Users\Ashok Reddy\Desktop\.Net Full Stack\C sharp(dotnet)\linq-application\dotnetCreateFolder\sample.pdf",FileMode.Create, FileAccess.Write);






using FileStream stream=new(@"sample.txt",FileMode.Open, FileAccess.Read);
byte[] data=Encoding.UTF8.GetBytes("Welcome to .net");
await streamPdf.WriteAsync(data);

//read data from files
using StreamReader reader=new StreamReader("sample.txt");
Console.WriteLine(reader.ReadToEnd());


//copying files using stream

using FileStream source=new (@"C:\Users\Ashok Reddy\Desktop\.Net Full Stack\C sharp(dotnet)\linq-application\sample.txt",FileMode.Open,FileAccess.Read);

using FileStream destination=new("destination.txt",FileMode.Create,FileAccess.Write
);

await source.CopyToAsync(destination);