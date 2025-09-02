import 'package:bon_assignment/enums/payment_status.dart';
import 'package:bon_assignment/models/credit_card_model.dart';
import 'package:bon_assignment/pages/brand_page.dart';
import 'package:bon_assignment/utils/format_date.dart';
import 'package:bon_assignment/utils/page_transitions.dart';
import 'package:bon_assignment/utils/payment_status_color.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<CreditCardModel> mockBills = [
      CreditCardModel(
        amount: 120.50,
        date: DateTime(2025, 9, 1),
        status: PaymentStatus.paid,
      ),
      CreditCardModel(
        amount: 89.00,
        date: DateTime(2025, 8, 25),
        status: PaymentStatus.pending,
      ),
      CreditCardModel(
        amount: 45.75,
        date: DateTime(2025, 8, 10),
        status: PaymentStatus.overdue,
      ),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('BON Task')),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          const SizedBox(height: 20),
          Center(
            child: Text(
              'You\'ve unlocked a \$10 reward!',
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: 20),
          Center(
            child: ElevatedButton(
              child: const Text('Choose Brand'),
              onPressed: () {
                Navigator.of(
                  context,
                ).push(PageTransitions(page: const BrandPage()));
              },
            ),
          ),
          const SizedBox(height: 20),
          ...mockBills.map((bill) {
            return Card(
              child: ListTile(
                title: Text("\$${bill.amount.toStringAsFixed(2)}"),
                subtitle: Text("Due Date: ${formatDate(bill.date)}"),
                trailing: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: statusColor(bill.status).withOpacity(0.15),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    statusLabel(bill.status),
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: statusColor(bill.status),
                    ),
                  ),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}
