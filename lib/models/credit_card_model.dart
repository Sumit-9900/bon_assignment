import 'package:bon_assignment/enums/payment_status.dart';

class CreditCardModel {
  final double amount;
  final DateTime date;
  final PaymentStatus status;

  CreditCardModel({
    required this.amount,
    required this.date,
    required this.status,
  });
}
