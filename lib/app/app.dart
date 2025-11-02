import 'package:flutter/material.dart';
import '../core/network/token_storage.dart';
import 'router.dart';
import 'theme.dart';
import '../features/auth/presentation/login_page.dart';
import '../features/dashboard/presentation/dashboard_page.dart';

class UpiApp extends StatefulWidget {
  const UpiApp({Key? key}) : super(key: key);

  @override
  State<UpiApp> createState() => _UpiAppState();
}

class _UpiAppState extends State<UpiApp> {
  bool _ready = false;
  String? _token;

  @override
  void initState() {
    super.initState();
    _initApp();
  }

  Future<void> _initApp() async {
    _token = await TokenStorage.getToken();
    setState(() => _ready = true);
  }

  @override
  Widget build(BuildContext context) {
    if (!_ready) {
      return const MaterialApp(
        home: Scaffold(
          body: Center(child: CircularProgressIndicator()),
        ),
      );
    }

    // ✅ Determine home widget directly
    final homeWidget = (_token != null && _token!.isNotEmpty)
        ? const DashboardPage()
        : const LoginPage();

    return MaterialApp(
      title: 'UPI Frontend',
      debugShowCheckedModeBanner: false,
      theme: appTheme,
      home: homeWidget,  // ✅ Use home instead of initialRoute
      onGenerateRoute: AppRouter.onGenerateRoute,  // ✅ For navigation
    );
  }
}