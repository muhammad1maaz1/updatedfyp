// File: lib/forgot_screen_3.dart
import 'package:flutter/material.dart';

class ForgotScreen3 extends StatefulWidget {
  const ForgotScreen3({super.key});

  @override
  State<ForgotScreen3> createState() => _ForgotScreen3State();
}

class _ForgotScreen3State extends State<ForgotScreen3> {
  static const Color brandYellow = Color(0xFFFFD400);
  static const Color screenBg = Colors.white;

  final _formKey = GlobalKey<FormState>();
  final TextEditingController _newPwdCtrl = TextEditingController();
  final TextEditingController _confirmPwdCtrl = TextEditingController();

  bool _obscureNew = true;
  bool _obscureConfirm = true;
  bool _isSubmitting = false;

  @override
  void dispose() {
    _newPwdCtrl.dispose();
    _confirmPwdCtrl.dispose();
    super.dispose();
  }

  String? _validatePassword(String? value) {
    if (value == null || value.isEmpty) return 'Please enter a password';
    if (value.length < 8) return 'Password must be at least 8 characters';
    return null;
  }

  void _onResetPassword() async {
    if (!_formKey.currentState!.validate()) return;

    final newPwd = _newPwdCtrl.text.trim();
    final confirm = _confirmPwdCtrl.text.trim();
    if (newPwd != confirm) {
      _showSnack('Passwords do not match', isError: true);
      return;
    }

    setState(() => _isSubmitting = true);

    // Simulate save/reset
    await Future.delayed(const Duration(milliseconds: 900));
    if (!mounted) return;
    setState(() => _isSubmitting = false);

    _showSnack('Password reset successfully', isError: false);

    // After a short delay, pop to login (or whichever route you prefer)
    Future.delayed(const Duration(milliseconds: 700), () {
      if (!mounted) return;
      // If you have a named route for login, replace with Navigator.pushReplacementNamed(...)
      Navigator.of(context).popUntil((route) => route.isFirst);
    });
  }

  void _showSnack(String message, {bool isError = true}) {
    final color = isError ? Colors.redAccent : Colors.green;
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message, style: const TextStyle(fontWeight: FontWeight.w700)),
        backgroundColor: color,
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  Widget _passwordField({
    required String label,
    required TextEditingController controller,
    required bool obscure,
    required VoidCallback toggle,
    String? Function(String?)? validator,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.w700)),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: screenBg,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: Colors.grey.shade300),
            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 6, offset: const Offset(0, 2))],
          ),
          child: TextFormField(
            controller: controller,
            obscureText: obscure,
            validator: validator,
            decoration: InputDecoration(
              contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
              suffixIcon: IconButton(
                icon: Icon(obscure ? Icons.visibility_off : Icons.visibility, color: Colors.black54),
                onPressed: toggle,
              ),
              border: InputBorder.none,
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    // Constrain width for larger screens like others
    final maxWidth = 520.0;
    return Scaffold(
      backgroundColor: screenBg,
      appBar: AppBar(
        backgroundColor: brandYellow,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black87),
        title: const Text('Reset Password', style: TextStyle(color: Colors.black87)),
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: maxWidth),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 8),
                  const Text('Create a new password', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
                  const SizedBox(height: 8),
                  const Text('Choose a strong password that you don\'t use elsewhere.', style: TextStyle(color: Colors.black54)),
                  const SizedBox(height: 22),

                  Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        _passwordField(
                          label: 'New Password',
                          controller: _newPwdCtrl,
                          obscure: _obscureNew,
                          toggle: () => setState(() => _obscureNew = !_obscureNew),
                          validator: _validatePassword,
                        ),
                        const SizedBox(height: 16),
                        _passwordField(
                          label: 'Confirm Password',
                          controller: _confirmPwdCtrl,
                          obscure: _obscureConfirm,
                          toggle: () => setState(() => _obscureConfirm = !_obscureConfirm),
                          validator: (v) {
                            final base = _validatePassword(v);
                            if (base != null) return base;
                            if (v != _newPwdCtrl.text) return 'Passwords do not match';
                            return null;
                          },
                        ),
                        const SizedBox(height: 26),

                        SizedBox(
                          height: 52,
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: _isSubmitting ? null : _onResetPassword,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: brandYellow,
                              foregroundColor: Colors.black,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                              elevation: 2,
                            ),
                            child: _isSubmitting ? const CircularProgressIndicator(color: Colors.black) : const Text('Reset Password', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
