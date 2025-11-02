import 'package:flutter/material.dart';
import '../../../core/widgets/input_field.dart';
import '../../../core/widgets/custom_button.dart';
import '../../../core/widgets/toast.dart';
import '../data/transaction_service.dart';

class TransferPage extends StatefulWidget {
  const TransferPage({Key? key}) : super(key: key);
  @override
  State<TransferPage> createState() => _TransferPageState();
}

class _TransferPageState extends State<TransferPage> {
  final _to = TextEditingController();
  final _amount = TextEditingController();
  final _ref = TextEditingController();
  bool _loading = false;
  final _svc = TransactionService();

  Future<void> _doTransfer() async {
    setState(() => _loading = true);
    try {
      final res = await _svc.transfer(_to.text.trim(), _amount.text.trim(), _ref.text.trim());
      AppToast.showSuccess(context, res['status'] == 'SUCCESS' ? 'Transfer successful' : 'Transfer failed');
      if (res['status'] == 'SUCCESS') Navigator.pop(context);
    } catch (e) {
      AppToast.showError(context, e.toString());
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Send Money')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              InputField(controller: _to, hint: 'recipient upi (e.g. bob@upi)'),
              const SizedBox(height: 12),
              InputField(controller: _amount, hint: 'amount', keyboardType: TextInputType.number),
              const SizedBox(height: 12),
              InputField(controller: _ref, hint: 'reference (optional)'),
              const SizedBox(height: 18),
              CustomButton(label: 'Send', loading: _loading, onPressed: _doTransfer),
            ],
          ),
        ),
      ),
    );
  }
}
