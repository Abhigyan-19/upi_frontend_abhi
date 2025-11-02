import 'package:flutter/material.dart';

class AppToast {
  static void showSuccess(BuildContext context, String msg) {
    _show(context, msg, Colors.greenAccent);
  }

  static void showError(BuildContext context, String msg) {
    _show(context, msg, Colors.redAccent);
  }

  static void _show(BuildContext context, String msg, Color bg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg), backgroundColor: bg, behavior: SnackBarBehavior.floating),
    );
  }
}
