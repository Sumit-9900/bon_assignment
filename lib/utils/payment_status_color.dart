import 'package:bon_assignment/enums/payment_status.dart';
import 'package:flutter/material.dart';

Color statusColor(PaymentStatus status) {
  switch (status) {
    case PaymentStatus.paid:
      return Colors.green;
    case PaymentStatus.pending:
      return Colors.orange;
    case PaymentStatus.overdue:
      return Colors.red;
  }
}
