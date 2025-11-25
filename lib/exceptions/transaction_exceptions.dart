import 'package:dart_exceptions/models/account.dart';

class SenderNotExistException implements Exception {
  String message;
  Account cause;

  SenderNotExistException({
    this.message = "A conta responsável por realizar a transferência não existe ou não pode ser encontrada!",
    required this.cause,
  });
}

class ReceiverNotExistException implements Exception {
  String message;
  Account cause;

  ReceiverNotExistException({
    this.message = "A conta beneficiaria da transação não existe ou não pode ser encontrada!",
    required this.cause,
  });
}

class InsufficientFundsException implements Exception {
  String message;
  Account cause;
  double amount;
  double taxes;

  InsufficientFundsException({
    this.message = "Fundos insuficientes para realizar a transação!",
    required this.cause,
    required this.amount,
    required this.taxes,
  });
}