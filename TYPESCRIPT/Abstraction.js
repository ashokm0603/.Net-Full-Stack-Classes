"use strict";
Object.defineProperty(exports, "__esModule", { value: true });
// implementing only UPI logic
class UPIPaymentProcess {
    UPI(totalPrice) {
        console.log(totalPrice, "Payment Process using UPI");
        if (Number(totalPrice).valueOf()) {
            return true;
        }
        else {
            return false;
        }
    }
}
// implementing only NetBanking Logic 
class NetBankingPaymentProcess extends UPIPaymentProcess {
    netBanking(totalPrice) {
        console.log(totalPrice, "Payment Process using netBanking");
        return true;
        ;
    }
}
// implementing only Card payment Logic
class cardPaymentProcess extends NetBankingPaymentProcess {
    cardPayment(totalPrice) {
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
    p1.transactionSuccess();
}
else {
    p1.transactionsFailed();
}
//# sourceMappingURL=Abstraction.js.map