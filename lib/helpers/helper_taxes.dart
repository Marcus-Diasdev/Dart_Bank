import 'package:dart_exceptions/models/account.dart';

class HelperTaxes {
  Future<double> calculateTaxesByAccount(accountId, double amount) async {
    Account account = await getAccountById(accountId);
    String? conta;
    if (amount < 5000){
      return 0.0;
    } else {
      if (account.accountType != null) {
        conta = account.accountType!.toUpperCase();
      } else{
        conta = null;
      }
      switch(conta){
        case "AMBROSIA":
          var total = (amount*0.005);
          return total;
        case "CANJICA":
          var total = (amount*0.0033);
          return total;
        case "PUDIM":
          var total = (amount*0.0025);
          return total;
        case "BRIGADEIRO":
          var total = (amount*0.0001);
          return total;
        default:
          var total = (amount*0.01);
          return total;
      }
    }
  }
  Future<Account> getAccountById(String accountId) async {
    await Future.delayed(Duration(seconds: 1));

  return Account(
    id: accountId,
    name: "Nome da Conta",
    lastName: "Sobrenome da Conta",
    balance: 10000,
    accountType: "AMBROSIA",
  );
}
}