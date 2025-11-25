import 'dart:convert';

class Transactions {
  String id;
  String senderAccountId;
  String receiverAccountId;
  DateTime date;
  double amount;
  double taxes;

  Transactions({
    required this.id,
    required this.senderAccountId,
    required this.receiverAccountId,
    required this.date,
    required this.amount,
    required this.taxes,
  });

  factory Transactions.fromMap(Map<String, dynamic> map){
    return Transactions(
      id: map["id"] as String,
      senderAccountId: map["senderAccountId"] as String,
      receiverAccountId: map["receiverAccountId"] as String,
      date: DateTime.parse(map["date"]),
      amount: map["amount"] as double,
      taxes: map["taxes"] as double,
      );
  }

  Map<String, dynamic> toMap(){
    return <String, dynamic>{
      "id": id,
      "senderAccountId": senderAccountId,
      "receiverAccountId": receiverAccountId,
      "date": date.toIso8601String(),
      "amount": amount,
      "taxes": taxes,
    };
  }

  Transactions copyWith({
    String? id,
    String? senderAccount,
    String? receiverAccount,
    DateTime? date,
    double? amount,
    double? taxes,
  }) {
    return Transactions(
      id: id ?? this.id,
      senderAccountId: senderAccountId,
      receiverAccountId: receiverAccountId,
      date: date ?? this.date,
      amount: amount ?? this.amount,
      taxes: taxes ?? this.taxes,
       );
  }

  String toJson() => json.encode(toMap());

  factory Transactions.fromJson(String source) =>
      Transactions.fromMap(json.decode(source) as Map<String, dynamic>);
  @override
  String toString() {
    return '\nTransação: $id\nConta enviando: $senderAccountId\nConta recebendo: $receiverAccountId\nHorário: $date\nValor: $amount\n Taxa: $taxes\n';
  }

  @override
  bool operator ==(covariant Transactions other) {
    if (identical(this, other)) return true;

    return other.id == id &&
        other.senderAccountId == senderAccountId &&
        other.receiverAccountId == receiverAccountId &&
        other.date == date &&
        other.amount == amount &&
        other.taxes == taxes;
  }

  @override
  int get hashCode {
    return id.hashCode ^ senderAccountId.hashCode ^ receiverAccountId.hashCode ^ date.hashCode ^ amount.hashCode ^ taxes.hashCode;
  }
}