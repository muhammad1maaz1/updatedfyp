import 'dart:math';
import 'package:flutter/material.dart';
import 'forgot_screen_1.dart'; // NEW: forgot screen import

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>
    with SingleTickerProviderStateMixin {
  static const Color brandYellow = Color(0xFFFFD400);
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _username = TextEditingController();
  final TextEditingController _password = TextEditingController();

  bool _loading = false;
  bool _obscurePassword = true;

  OverlayEntry? _currentOverlay;

  @override
  void dispose() {
    _username.dispose();
    _password.dispose();
    _removeCurrentOverlay();
    super.dispose();
  }

  void _removeCurrentOverlay() {
    try {
      _currentOverlay?.remove();
    } catch (_) {}
    _currentOverlay = null;
  }

  void _showTopMessage(String message,
      {bool isError = true, Duration duration = const Duration(seconds: 2)}) {
    _removeCurrentOverlay();
    final media = MediaQuery.of(context);
    final topPadding = media.padding.top;

    final overlay = OverlayEntry(
      builder: (context) {
        return Positioned(
          top: topPadding + 12,
          left: 16,
          right: 16,
          child: Material(
            color: Colors.transparent,
            child: _TopToastWidget(
              message: message,
              isError: isError,
            ),
          ),
        );
      },
    );

    _currentOverlay = overlay;
    Overlay.of(context)?.insert(overlay);

    Future.delayed(duration, () {
      if (_currentOverlay == overlay) {
        _removeCurrentOverlay();
      }
    });
  }

  void _onLogin() {
    final username = _username.text.trim();
    final password = _password.text.trim();

    // Specific empty-field messages
    if (username.isEmpty && password.isEmpty) {
      _showTopMessage('Please enter username & password');
      return;
    }
    if (username.isEmpty) {
      _showTopMessage('Please enter username');
      return;
    }
    if (password.isEmpty) {
      _showTopMessage('Please enter password');
      return;
    }

    // existing validation rules
    if (username.length < 3) {
      _showTopMessage('Username must be at least 3 characters.');
      return;
    }
    if (password.length < 8) {
      _showTopMessage('Password must be at least 8 characters.');
      return;
    }

    setState(() => _loading = true);
    Future.delayed(const Duration(milliseconds: 900), () {
      if (!mounted) return;
      setState(() => _loading = false);
      _showTopMessage('Login successful', isError: false);

      Future.delayed(const Duration(milliseconds: 600), () {
        if (!mounted) return;

        // NEW: route to admin if username contains "admin" (case-insensitive)
        final lower = username.toLowerCase();
        final route = lower.contains('admin') ? '/admin' : '/user';

        Navigator.pushReplacementNamed(context, route);
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: Column(
                children: [
                  SizedBox(
                    height: size.height * 0.23,
                    child: Image.asset('assets/images/bee_login.png',
                        fit: BoxFit.contain),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Login to SignRoute',
                    style: TextStyle(
                      color: brandYellow,
                      fontWeight: FontWeight.w800,
                      fontSize: 18,
                    ),
                  ),
                  const SizedBox(height: 18),
                  Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        // Username
                        Container(
                          decoration: _boxDecoration(),
                          child: TextFormField(
                            controller: _username,
                            decoration: const InputDecoration(
                              border: InputBorder.none,
                              hintText: 'Username',
                              prefixIcon: Icon(Icons.person_outline),
                              contentPadding: EdgeInsets.all(14),
                            ),
                          ),
                        ),
                        const SizedBox(height: 14),
                        // Password
                        Container(
                          decoration: _boxDecoration(),
                          child: TextFormField(
                            controller: _password,
                            obscureText: _obscurePassword,
                            decoration: InputDecoration(
                              border: InputBorder.none,
                              hintText: 'Password',
                              prefixIcon: const Icon(Icons.lock_outline),
                              contentPadding: const EdgeInsets.all(14),
                              suffixIcon: IconButton(
                                icon: Icon(_obscurePassword
                                    ? Icons.visibility_off
                                    : Icons.visibility),
                                onPressed: () {
                                  setState(() {
                                    _obscurePassword = !_obscurePassword;
                                  });
                                },
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 14),

                        // Forgot password -> NAVIGATE to forgot screen (updated)
                        TextButton(
                          onPressed: () {
                            // navigate to the new forgot screen
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => const ForgotScreen1()),
                            );
                          },
                          child: const Text(
                            'Forgot Password?',
                            style: TextStyle(
                                color: Colors.black87,
                                fontWeight: FontWeight.w600),
                          ),
                        ),
                        const SizedBox(height: 10),

                        // Register
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text("Don't have an account? "),
                            GestureDetector(
                              onTap: () =>
                                  Navigator.pushNamed(context, '/register'),
                              child: const Text(
                                'Register',
                                style: TextStyle(
                                  color: brandYellow,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),

                        // Login button
                        SizedBox(
                          width: double.infinity,
                          height: 56,
                          child: ElevatedButton(
                            onPressed: _loading ? null : _onLogin,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: brandYellow,
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: _loading
                                ? const CircularProgressIndicator(strokeWidth: 2)
                                : const Text(
                              'LOGIN',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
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

  BoxDecoration _boxDecoration() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(10),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.05),
          offset: const Offset(0, 2),
          blurRadius: 6,
        ),
      ],
      border: Border.all(color: Colors.grey.shade300),
    );
  }
}

class _TopToastWidget extends StatefulWidget {
  final String message;
  final bool isError;

  const _TopToastWidget({required this.message, required this.isError});

  @override
  State<_TopToastWidget> createState() => _TopToastWidgetState();
}

class _TopToastWidgetState extends State<_TopToastWidget>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<Offset> _offsetAnim;
  late final Animation<double> _opacityAnim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 260));
    _offsetAnim =
        Tween<Offset>(begin: const Offset(0, -0.25), end: Offset.zero).animate(
          CurvedAnimation(parent: _ctrl, curve: Curves.easeOut),
        );
    _opacityAnim = CurvedAnimation(parent: _ctrl, curve: Curves.easeOut);
    _ctrl.forward();
  }

  @override
  void dispose() {
    _ctrl.reverse();
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bgColor =
    widget.isError ? Colors.yellow.shade300 : Colors.green.shade300;
    return SlideTransition(
      position: _offsetAnim,
      child: FadeTransition(
        opacity: _opacityAnim,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.12),
                blurRadius: 10,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  widget.message,
                  style: const TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              GestureDetector(
                onTap: () {
                  _ctrl.reverse();
                },
                child: const Icon(Icons.close, size: 18),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
