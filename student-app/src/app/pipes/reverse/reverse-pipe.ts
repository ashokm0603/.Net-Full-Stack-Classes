import { Injectable, Pipe, PipeTransform } from "@angular/core";


@Injectable({
  providedIn:"root"
})
@Pipe({
  name:"reverse",
  standalone:true
})
export  class ReversePipe implements PipeTransform{
  transform(value: string, ...args: any[]):string {
    return value.split("").reverse().join("");
  }
}
