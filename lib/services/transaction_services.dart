import 'dart:async';
import 'dart:convert';
import 'package:dart_exceptions/api_key/api_key.dart';
import 'package:dart_exceptions/exceptions/transaction_exceptions.dart';
import 'package:dart_exceptions/helpers/helper_taxes.dart';
import 'package:dart_exceptions/models/account.dart';
import 'package:dart_exceptions/models/transactions.dart';
import 'package:dart_exceptions/services/account_service.dart';
import 'package:dart_exceptions/url.dart';
import 'package:http/http.dart';

class TransactionServices {
  final AccountService _accountService = AccountService();
  final HelperTaxes calculateTaxesByAccount = HelperTaxes();
  final StreamController<String> _streamController = StreamController<String>();
  Stream<String> get streamInfos => _streamController.stream;


  Future<void> makeTransaction({
    required String senderAccountId,
    required String receiverAccountId,
    required double amount
    }) async {
      List<Account> listAccounts = await _accountService.getAll();
      Account senderAccount = listAccounts.firstWhere((acc) => acc.id == senderAccountId,);
      Account receiverAccount = listAccounts.firstWhere((acc) => acc.id == receiverAccountId,);
      double taxes = await HelperTaxes().calculateTaxesByAccount(senderAccountId, amount);
      double total = amount + taxes;
      if (senderAccountId == null || !listAccounts.any((account) => account.id == senderAccountId)){
        throw SenderNotExistException(
          cause: senderAccount,
        );
      }
      if (receiverAccountId == null || !listAccounts.any((account) => account.id == receiverAccountId)){
        throw ReceiverNotExistException(
          cause: receiverAccount,
        );
      }
      if (senderAccount.balance < total) {
        throw InsufficientFundsException(
          cause: senderAccount,
          amount: amount,
          taxes: taxes,
        );
      }
      senderAccount.balance -= (total);
      receiverAccount.balance += amount;

      listAccounts[listAccounts.indexWhere(
        (acc) => acc.id == senderAccount.id,
      )] = senderAccount;

      listAccounts[listAccounts.indexWhere(
        (acc) => acc.id == receiverAccount.id,
      )] = receiverAccount;

      List<Transactions> listTransactions = await getAll();
      var numeroId = (listTransactions.length + 1);

      Transactions newTransaction = Transactions(
        id: "000-000-$numeroId",
        senderAccountId: senderAccount.id,
        receiverAccountId: receiverAccount.id,
        date: DateTime.now(),
        amount: amount,
        taxes: taxes,
      );

      print("Transação realizada com sucesso!");
      print("Transação feita por ${senderAccount.name} para ${receiverAccount.name} no valor de R\$$total.");

      await addTransaction(newTransaction);
      await _accountService.save(listAccounts, accountName: senderAccount.name);
      await _accountService.save(listAccounts, accountName: receiverAccount.name);
    
    }

    Future<List<Transactions>> getAll() async {
      Response response = await get(Uri.parse(url));
      _streamController.add("${DateTime.now()} | Requisição de leitura.");

      Map<String, dynamic> mapResponse = json.decode(response.body);
      if (mapResponse["files"] != null &&
      mapResponse["files"]["transaction.json"] != null &&
      mapResponse["files"]["transaction.json"]["content"] != null) {
        List<dynamic> listDynamic = json.decode(mapResponse["files"]["transaction.json"]["content"]);

        List<Transactions> listTransactions = [];

        for (dynamic dyn in listDynamic) {
          Map<String, dynamic> mapTransaction = dyn as Map<String, dynamic>;
          Transactions transaction = Transactions.fromMap(mapTransaction);
          listTransactions.add(transaction);
        }

        return listTransactions;
      } else {
        return [];
      }}

    addTransaction(Transactions transaction) async {
    List<Transactions> listTransactions = await getAll();
    listTransactions.add(transaction);

    await save(listTransactions, transactionName: transaction.id);
  }

  save(List<Transactions> listTransactions, {String transactionName = ""}) async {
    List<Map<String, dynamic>> listContent = [];
    for (Transactions transaction in listTransactions) {
      listContent.add(transaction.toMap());
    }

    String content = json.encode(listContent);

    Response response = await post(
      Uri.parse(url),
      headers: {"Authorization": "Bearer $apiKey"},
      body: json.encode({
        "description": "transaction.json",
        "public": true,
        "files": {
          "transaction.json": {
            "content": content,
          }
        }
      }),
    );

    if (response.statusCode.toString()[0] == "2") {
      _streamController.add(
          "${DateTime.now()} | Requisição adição bem sucedida ($transactionName).");
    } else {
      _streamController
          .add("${DateTime.now()} | Requisição falhou ($transactionName).");
    }
  }
}