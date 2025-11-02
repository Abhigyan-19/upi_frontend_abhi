import 'package:flutter/material.dart';
import 'package:upi_frontend/features/models/transaction_response.dart';

class TransactionCard extends StatelessWidget {
  final TransactionResponse transaction;

  const TransactionCard({super.key, required this.transaction});

  @override
  Widget build(BuildContext context) {
    final isCredit = transaction.fromUpi != null &&
        transaction.fromUpi!.isNotEmpty &&
        transaction.toUpi == null;

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      color: Colors.black12,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: isCredit ? Colors.green : Colors.red,
          child: Icon(
            isCredit ? Icons.arrow_downward : Icons.arrow_upward,
            color: Colors.white,
          ),
        ),
        title: Text(
          isCredit ? "Received from ${transaction.fromUpi}" : "Sent to ${transaction.toUpi}",
          style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        subtitle: Text(
          "Ref: ${transaction.reference} | ${transaction.timestamp}",
          style: const TextStyle(color: Colors.white70, fontSize: 12),
        ),
        trailing: Text(
          "${isCredit ? "+" : "-"} ₹${transaction.amount}",
          style: TextStyle(
            color: isCredit ? Colors.greenAccent : Colors.redAccent,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
      ),
    );
  }
}
