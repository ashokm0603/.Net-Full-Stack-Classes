interface Transaction {
    UPI(totalPrice: number | undefined): void | boolean;
    netBanking(totalPrice: number): void | boolean;
    cardPayment(totalPrice: number): void | boolean;
}
// implementing only UPI logic
abstract class UPIPaymentProcess implements Transaction {
    UPI(totalPrice: number | undefined): boolean {
        console.log(totalPrice, "Payment Process using UPI");
        if (Number(totalPrice).valueOf()) {
            return true;
        }else{
            return false
        }
    }
    abstract netBanking(totalPrice: number): boolean;
    abstract cardPayment(totalPrice: number): boolean;
}

// implementing only NetBanking Logic 
abstract class NetBankingPaymentProcess extends UPIPaymentProcess {
    netBanking(totalPrice: number): boolean {
        console.log(totalPrice, "Payment Process using netBanking");
        return true;;
    }
    abstract cardPayment(totalPrice: number): boolean;
}

// implementing only Card payment Logic
class cardPaymentProcess extends NetBankingPaymentProcess {
    cardPayment(totalPrice: number): boolean {
        console.log(totalPrice, "Payment Process using Card");
        return true;
    }
}

class PaymentProcess extends cardPaymentProcess {
    transactionSuccess() {
        console.log("Transaction Successful.....😊");
    }
    transactionsFailed() {
        console.log("Transaction Failed.....😊");
    }
}

let p1 = new PaymentProcess();

if (p1.UPI(undefined)) {
    p1.transactionSuccess()
} else {
    p1.transactionsFailed()
}
