import 'package:flutter/material.dart';
import '../../../core/widgets/input_field.dart';
import '../../../core/widgets/custom_button.dart';
import '../../../core/widgets/toast.dart';
import '../../auth/data/auth_service.dart';
import '../../auth/models/register_request.dart';
import '../../../app/router.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({Key? key}) : super(key: key);
  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _u = TextEditingController();
  final _p = TextEditingController();
  bool _loading = false;
  final _auth = AuthService();

  Future<void> _doRegister() async {
    final username = _u.text.trim();
    final password = _p.text;

    if (username.isEmpty || password.isEmpty) {
      AppToast.showError(context, 'Please enter username and password.');
      return;
    }

    setState(() => _loading = true);
    try {
      // Construct RegisterRequest matching backend DTO:
      // initialBalance must be String (as your backend expects)
      final req = RegisterRequest(
        username: username,
        password: password,
        // If your RegisterRequest class only takes username & password
        // and fills upiId/initialBalance in toJson(), you can use:
        // RegisterRequest(username: username, password: password)
        //
        // But if it requires all fields, use this constructor instead:
        // (the line below assumes your RegisterRequest has named params
        // for upiId and initialBalance)
        upiId: username,               // auto assign UPI same as username
        initialBalance: "100.00",     // must be String for backend
      );

      await _auth.register(req);
      AppToast.showSuccess(context, 'Registered. Please login.');
      if (!mounted) return;
      Navigator.pushReplacementNamed(context, Routes.login);
    } catch (e) {
      AppToast.showError(context, e.toString());
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  void dispose() {
    _u.dispose();
    _p.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Register')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              InputField(controller: _u, hint: 'username (upi)'),
              const SizedBox(height: 12),
              InputField(controller: _p, hint: 'password', obscure: true),
              const SizedBox(height: 16),
              CustomButton(label: 'Register', loading: _loading, onPressed: _doRegister),
            ],
          ),
        ),
      ),
    );
  }
}
