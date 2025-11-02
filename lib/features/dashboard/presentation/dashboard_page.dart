import 'package:flutter/material.dart';
import '../../../core/network/dio_client.dart';
import '../../../core/constants/api_endpoints.dart';
import '../../../core/widgets/custom_button.dart';
import '../../../core/widgets/toast.dart';
import '../../../core/network/token_storage.dart';
import '../../../app/router.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({Key? key}) : super(key: key);
  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  String _balance = '0.00';
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _fetchBalance();
  }

  Future<void> _fetchBalance() async {
    setState(() => _loading = true);
    try {
      await DioClient().attachToken();
      final resp = await DioClient().dio.get(ApiEndpoints.balance);
      setState(() {
        final data = resp.data;
        if (data is Map && data.containsKey('balance')) {
          _balance = data['balance'].toString();
        } else {
          _balance = resp.data.toString();
        }
      });
    } catch (e) {
      AppToast.showError(context, 'Failed to load balance');
    } finally {
      setState(() => _loading = false);
    }
  }

  Future<void> _logout() async {
    await TokenStorage.clear();
    if (!mounted) return;
    Navigator.pushNamedAndRemoveUntil(context, Routes.login, (_) => false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        actions: [
          IconButton(onPressed: _fetchBalance, icon: const Icon(Icons.refresh)),
          IconButton(onPressed: _logout, icon: const Icon(Icons.logout)),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Card(
              color: const Color(0xFF071521),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: ListTile(
                leading: const Icon(Icons.account_balance_wallet, size: 36, color: Colors.tealAccent),
                title: const Text('Available Balance'),
                subtitle: _loading ? const CircularProgressIndicator() : Text('₹ $_balance', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              ),
            ),
            const SizedBox(height: 20),
            Wrap(
              spacing: 12,
              children: [
                CustomButton(label: 'Send', onPressed: () => Navigator.pushNamed(context, Routes.transfer)),
                CustomButton(label: 'History', onPressed: () => Navigator.pushNamed(context, Routes.transactions)),
              ],
            ),
            const SizedBox(height: 20),
            const Align(alignment: Alignment.centerLeft, child: Text('Recent Transactions', style: TextStyle(fontWeight: FontWeight.bold))),
            const SizedBox(height: 8),
            // placeholder recent tx
            const ListTile(title: Text('No recent transactions'), subtitle: Text('Make a transfer to see history')),
          ],
        ),
      ),
    );
  }
}
