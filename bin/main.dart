// import 'package:dart_exceptions/exceptions/transaction_exceptions.dart';
import 'package:dart_exceptions/screens/account_screen.dart';
// import 'package:dart_exceptions/services/transaction_services.dart';

// void main() {
//   TransactionServices().makeTransaction(
//     senderAccountId: "ID002",
//     receiverAccountId: "ID001",
//     amount: 5000,
//     ).catchError((e){
//       print(e.message);
//       print("${e.cause.name} possui saldo R\$${e.cause.balance} que é menor que R\$${e.amount + e.taxes}!");
//     }, test: (error) => error is InsufficientFundsException).then((value) {
// },);
// }

void main() {
  AccountScreen accountScreen = AccountScreen();
  accountScreen.initializeStream();
  accountScreen.runChatBot();
}

// void main(){
//   print("Inicio da main");
//   function01();
//   print("Fim da main");
// }

// void function01(){
//   print("Começou a função 01");
//   function02();
//   print("Finalizou a função 01");
// }

// void function02(){
//   print("Começou a função 02");
//   for (int i = 1; i <= 5; i++){
//     print(i);
//   }
//   print("Finalizou a função 02");
// }