// File: lib/forgot_screen_1.dart
import 'package:flutter/material.dart';
import 'forgot_screen_2.dart';

class ForgotScreen1 extends StatefulWidget {
  const ForgotScreen1({super.key});

  @override
  State<ForgotScreen1> createState() => _ForgotScreen1State();
}

class _ForgotScreen1State extends State<ForgotScreen1> {
  static const Color screenBg = Colors.white;
  static const Color brandYellow = Color(0xFFFFD400);

  final TextEditingController _emailCtrl = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  OverlayEntry? _overlayEntry;

  @override
  void dispose() {
    _emailCtrl.dispose();
    super.dispose();
  }

  // Custom top popup
  void _showTopPopup(String message, Color bgColor) {
    _overlayEntry?.remove();

    _overlayEntry = OverlayEntry(
      builder: (context) => Positioned(
        top: MediaQuery.of(context).padding.top + 10,
        left: 16,
        right: 16,
        child: Material(
          color: Colors.transparent,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 6,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Flexible(
                  child: Text(
                    message,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: bgColor.computeLuminance() > 0.5
                          ? Colors.black
                          : Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );

    Overlay.of(context).insert(_overlayEntry!);
    Future.delayed(const Duration(seconds: 2), () {
      _overlayEntry?.remove();
      _overlayEntry = null;
    });
  }

  void _onContinue() {
    final email = _emailCtrl.text.trim();
    if (email.isEmpty) {
      _showTopPopup('Please enter your email', Colors.redAccent);
      return;
    }
    if (!email.contains('@gmail.com') || email.length < 5) {
      _showTopPopup('Please enter a valid email', Colors.redAccent);
      return;
    }

    // Show success popup then navigate to ForgotScreen2
    _showTopPopup('Verification code sent to your email', brandYellow);

    // small delay so user sees popup then navigate
    Future.delayed(const Duration(milliseconds: 700), () {
      if (!mounted) return;
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const ForgotScreen2()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: screenBg,
      appBar: AppBar(
        backgroundColor: brandYellow,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black87),
        title: const Text('Forgot Password',
            style: TextStyle(color: Colors.black87)),
        centerTitle: false,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 20),
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 520),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        // 🐝 Bee image moved slightly downward
                        Transform.translate(
                          offset: const Offset(0, 10), // moved down 10 pixels
                          child: Container(
                            width: size.width * 0.56,
                            height: size.width * 0.38,
                            decoration: BoxDecoration(
                              color: screenBg,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            alignment: Alignment.center,
                            child: Image.asset(
                              'assets/images/forgot_bee.png',
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),

                        const SizedBox(height: 35), // moved text a bit lower
                        const Text(
                          'Forgot Password?',
                          style: TextStyle(
                              fontSize: 22, fontWeight: FontWeight.w800),
                        ),
                        const SizedBox(height: 10),
                        const Text(
                          'Enter your account email. We will send a code to reset your password.',
                          textAlign: TextAlign.center,
                          style:
                          TextStyle(fontSize: 14, color: Colors.black54),
                        ),
                        const SizedBox(height: 40), // email field moved down

                        // Email field
                        Form(
                          key: _formKey,
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(10),
                              border:
                              Border.all(color: Colors.grey.shade300),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.03),
                                  blurRadius: 6,
                                  offset: const Offset(0, 2),
                                )
                              ],
                            ),
                            child: TextFormField(
                              controller: _emailCtrl,
                              keyboardType: TextInputType.emailAddress,
                              decoration: const InputDecoration(
                                hintText: 'Email address',
                                border: InputBorder.none,
                                contentPadding: EdgeInsets.all(14),
                                prefixIcon: Icon(Icons.email_outlined),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // Continue button fixed at bottom
              Padding(
                padding: const EdgeInsets.only(bottom: 10, top: 10),
                child: SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    onPressed: _onContinue,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: brandYellow,
                      foregroundColor: Colors.black,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: const Text(
                      'Continue',
                      style: TextStyle(
                          fontSize: 16, fontWeight: FontWeight.w700),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
