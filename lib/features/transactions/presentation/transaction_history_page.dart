import 'package:flutter/material.dart';
import '../../../core/widgets/toast.dart';
import '../data/transaction_service.dart';

class TransactionHistoryPage extends StatefulWidget {
  const TransactionHistoryPage({Key? key}) : super(key: key);
  @override
  State<TransactionHistoryPage> createState() => _TransactionHistoryPageState();
}

class _TransactionHistoryPageState extends State<TransactionHistoryPage> {
  final _svc = TransactionService();
  List<dynamic> _list = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => _loading = true);
    try {
      _list = await _svc.history();
    } catch (e) {
      AppToast.showError(context, 'Failed to fetch history');
    } finally {
      setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Transaction History')),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: _list.length,
              itemBuilder: (c, i) {
                final t = _list[i];
                final from = t['fromUpi'] ?? '-';
                final to = t['toUpi'] ?? '-';
                final amount = t['amount'] ?? '-';
                final status = t['status'] ?? '-';
                final ref = t['reference'] ?? '';
                return ListTile(
                  title: Text('$from → $to'),
                  subtitle: Text('$ref • $status'),
                  trailing: Text(amount.toString()),
                );
              }),
    );
  }
}
