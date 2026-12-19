import { Component } from '@angular/core';

@Component({
  imports: [],
  selector: 'app-send-email',
  styleUrl: './send-email.css',
  templateUrl: './send-email.html',
})
export class SendEmail {
  message=`hey Hi Dear 
            TCS HR This Side .. Congratulation your shortlisted round two
            please follow for next round
            
            Regard 
            ------
            HR
            hr@tcs.com`

      sendMessage(){
        return this.message;
      }
}
