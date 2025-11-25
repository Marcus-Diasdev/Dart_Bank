import 'dart:io';
import 'package:dart_exceptions/models/transactions.dart';
import 'package:dart_exceptions/services/account_service.dart';
import 'package:dart_exceptions/services/transaction_services.dart';
import 'package:http/http.dart';
import '../models/account.dart';

class AccountScreen{
  final AccountService _accountService = AccountService();
  final TransactionServices _transactionServices = TransactionServices();

  void initializeStream() {
    _accountService.streamInfos.listen(
      (event) {
        print(event);
      },
    );
    _transactionServices.streamInfos.listen(
      (event) {
        print(event);
      },
    );
  }

  void runChatBot() async {
    print("Bom dia! Eu sou o Lewis, assistente do Banco d'Ouro!");
    print("Que bom te ter aqui com a gente.\n");

    bool isRunning = true;
    while (isRunning) {
      print("Como eu posso te ajudar? (digite o número desejado)");
      print("1 — 👀 Ver todas sua contas.");
      print("2 — ➕ Adicionar nova conta.");
      print("3 — 💵 Ver todas as transações.");
      print("4 — 💸 Realizar nova transação.");
      print("5 — Deletar conta");
      print("6 — Sair\n");

      String? input = stdin.readLineSync();

      if (input != null) {
        switch (input) {
          case "1":
            {
              List<Account> listAccounts = await _getAllAccounts();
              print(listAccounts);
              break;
            }
          case "2":
            {
              await _addExampleAccount();
              break;
            }
          case "3":
            {
              List<Transactions> listTransactions = await _getAllTransaction();
              print(listTransactions);
              break;
            }
          case "4": 
            {
              await _addTransaction();
              break;
            }
          case "5":
            {
              await _deleteAccount();
              break;
            }
          case "6":
            {
              isRunning = false;
              print("Te vejo na próxima. 👋");
              break;
            }
          default:
            {
              print("Não entendi. Tente novamente.");
            }
        }
      }
    }
  }

  _getAllAccounts() async {
    try {
      List<Account> listAccounts = await _accountService.getAll();
      return listAccounts;
    } on ClientException catch (clientException) {
      print("Não foi possível alcançar o servidor.");
      print("Tente novamente mais tarde.");
      print(clientException.message);
      print(clientException.uri);
    } on Exception {
      print("Não consegui recuperar os dados da conta.");
      print("Tente novamente mais tarde.");
    } finally {
      print("${DateTime.now()} | Ocorreu uma tentativa de consulta.");
    }
  }

  _addExampleAccount() async {
    try {
    Account example = Account(
      id: "ID667",
      name: "Sasuke",
      lastName: "Uchiha",
      balance: 8005.0,
      accountType: "Brigadeiro",
    );

    await _accountService.addAccount(example);
    } on Exception catch (e){
      print("Ocorreu um problema ao tentar adicionar a nova conta => ${e.runtimeType}");
    }
  }

  _getAllTransaction() async {
    try {
      List<Transactions> listTransactions = await _transactionServices.getAll();
      return listTransactions;
    } on ClientException catch (clientException) {
      print("Não foi possível alcançar o servidor.");
      print("Tente novamente mais tarde.");
      print(clientException.message);
      print(clientException.uri);
    } on Exception {
      print("Não consegui recuperar os dados da conta.");
      print("Tente novamente mais tarde.");
    } finally {
      print("${DateTime.now()} | Ocorreu uma tentativa de consulta.");
    }
  }

  _addTransaction() async {
    try {
      List<Account> listAccount = await _getAllAccounts();
      String? conta1;
      String? conta2;
      double? transferencia;
      while (true) {
        print("Digite o ID da sua conta: (exemplo: ID000)");
        conta1 = stdin.readLineSync();
        if (conta1 != null && listAccount.any((account) => account.id == conta1)) {
          while (true) {
            print("Digite o ID da conta para qual deseja realizar a transferência: (exemplo: ID000)");
            conta2 = stdin.readLineSync();
            if (conta2 != null && listAccount.any((account) => account.id == conta2)) {
              while (true) {
                print("Digite o valor que você deseja transferir:");
                transferencia = double.tryParse(stdin.readLineSync()!);
                if (transferencia != null && transferencia > 0) {
                  if (transferencia <= listAccount.firstWhere((acc) => acc.id == conta1,).balance) {
                    break; // Sai do loop de transferência
                  } else {
                    print("Erro! Você não tem saldo suficiente para realizar essa operação. Tente novamente com um valor mais baixo.");
                  }
                } else {
                  print("Erro! Digite um número válido maior do que 0!");
                }
              }
              break; // Sai do loop da conta 2
            } else {
              print("Erro! A conta para qual você deseja transferir é inválida! Você digitou o id $conta2. Tente novamente.");
            }
          }
          break; // Sai do loop da conta 1
        } else {
          throw Exception("Erro! A sua conta é inválida! Você digitou o id $conta1. Tente novamente.");
        }
      }

      await TransactionServices().makeTransaction(senderAccountId: conta1, receiverAccountId: conta2, amount: transferencia);

      
  } on Exception catch (e){
        print("Ocorreu um problema ao tentar adicionar a nova transação => ${e.runtimeType}");
      }
  }

  _deleteAccount() async{
    List<Account> listAccount = await _getAllAccounts();
    while (true){
      print("Digite o ID da conta que você deseja deletar:");
      String? input = stdin.readLineSync();
      if (input != null && listAccount.any((account) => account.id == input)){
        Account deleteAccount = listAccount.firstWhere((acc) => acc.id == input,);
        while (true) {
          print("Tem certeza que deseja deletar a conta de ${deleteAccount.name} ${deleteAccount.lastName}? (Digite 's' para sim e 'n' para não)");
          String? resposta = stdin.readLineSync();
          if (resposta != null && resposta == "s") {
            print("A conta ${deleteAccount.id} de ${deleteAccount.name} ${deleteAccount.lastName} foi deletada com sucesso.");
            return await AccountService().deleteAccount(input);
          } else if (resposta != null && resposta == "n") {
            return print("A conta ${deleteAccount.id} de ${deleteAccount.name} ${deleteAccount.lastName} não foi deletada.");
          } else {
            print("Erro! Digite 's' ou 'n'!");
          }
        }
      } else {
        print("Digite uma conta válida!");
      }
    }
  }
}
