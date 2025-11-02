import 'package:flutter/material.dart';
import '../../../core/widgets/input_field.dart';
import '../../../core/widgets/custom_button.dart';
import '../../../core/widgets/toast.dart';
import '../../auth/data/auth_service.dart';
import '../../auth/models/login_request.dart';
import '../../../app/router.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({Key? key}) : super(key: key);

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _u = TextEditingController();
  final _p = TextEditingController();
  bool _loading = false;
  final _auth = AuthService();

  Future<void> _doLogin() async {
    setState(() => _loading = true);
    try {
      final lr = await _auth.login(
        LoginRequest(username: _u.text.trim(), password: _p.text),
      );

      if (lr == null || lr.username.isEmpty) {
        AppToast.showError(context, "Login failed, invalid credentials");
        return;
      }

      AppToast.showSuccess(context, 'Welcome ${lr.username}');

      if (!mounted) return;
      Navigator.pushReplacementNamed(context, Routes.dashboard);
    } catch (e) {
      AppToast.showError(context, e.toString());
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 900),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // left visual
                Expanded(
                  child: Container(
                    height: 520,
                    margin: const EdgeInsets.all(16),
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: const Color(0xFF071123),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [ // ✅ Removed 'const' here
                        const Text(
                          'UPI Wallet',
                          style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 8),
                        const Text('Secure • Fast • Web', style: TextStyle(color: Colors.white70)),
                      ],
                    ),
                  ),
                ),

                const SizedBox(width: 20),

                // form
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: const Color(0xFF071823),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text('Sign in', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 18),
                        InputField(controller: _u, hint: 'username (upi)'),
                        const SizedBox(height: 12),
                        InputField(controller: _p, hint: 'password', obscure: true),
                        const SizedBox(height: 20),
                        CustomButton(label: 'Login', loading: _loading, onPressed: _doLogin),
                        const SizedBox(height: 12),
                        TextButton(
                          onPressed: () => Navigator.pushNamed(context, Routes.register),
                          child: const Text('Create account', style: TextStyle(color: Colors.tealAccent)),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}