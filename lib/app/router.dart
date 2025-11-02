import 'package:flutter/material.dart';
import '../features/auth/presentation/login_page.dart';
import '../features/auth/presentation/register_page.dart';
import '../features/dashboard/presentation/dashboard_page.dart';
import '../features/transactions/presentation/transfer_page.dart';
import '../features/transactions/presentation/transaction_history_page.dart';

class Routes {
  static const login = '/';
  static const register = '/register';
  static const dashboard = '/dashboard';
  static const transfer = '/transfer';
  static const transactions = '/transactions';
}

class AppRouter {
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.register:
        return MaterialPageRoute(builder: (_) => const RegisterPage());
      case Routes.dashboard:
        return MaterialPageRoute(builder: (_) => const DashboardPage());
      case Routes.transfer:
        return MaterialPageRoute(builder: (_) => const TransferPage());
      case Routes.transactions:
        return MaterialPageRoute(builder: (_) => const TransactionHistoryPage());
      case Routes.login:
      default:
        return MaterialPageRoute(builder: (_) => const LoginPage());
    }
  }

  // ✅ Changed from static variable to static getter method
  static Map<String, WidgetBuilder> get routes {
    return {
      Routes.login: (context) => const LoginPage(),
      Routes.register: (context) => const RegisterPage(),
      Routes.dashboard: (context) => const DashboardPage(),
      Routes.transfer: (context) => const TransferPage(),
      Routes.transactions: (context) => const TransactionHistoryPage(),
    };
  }
}