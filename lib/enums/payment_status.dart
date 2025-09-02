enum PaymentStatus { paid, pending, overdue }

String statusLabel(PaymentStatus status) {
  switch (status) {
    case PaymentStatus.paid:
      return "Paid";
    case PaymentStatus.pending:
      return "Pending";
    case PaymentStatus.overdue:
      return "Overdue";
  }
}
