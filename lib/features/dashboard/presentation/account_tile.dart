import 'package:flutter/material.dart';

class AccountTile extends StatelessWidget {
  final String upi;
  final String balance;
  const AccountTile({Key? key, required this.upi, required this.balance}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFF071521),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: const Icon(Icons.account_circle),
        title: Text(upi),
        subtitle: Text('₹ $balance'),
      ),
    );
  }
}
