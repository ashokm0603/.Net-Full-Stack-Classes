import { Pipe, PipeTransform } from '@angular/core';

@Pipe({
  name: 'hideno',
})
export class HidenoPipe implements PipeTransform {
  transform(value: number): string {


    //   ramu@gmail.com       ->r***@gmail.com
    //   saikumar@gmail.com   ->s*******@gmail.com

    let stringValue = "" + value + "".toString();//987456   1230
    stringValue=stringValue.substring(5,10);

    return "*".repeat(6).concat(stringValue);
  }
}
