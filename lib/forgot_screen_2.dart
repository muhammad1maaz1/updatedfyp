// File: lib/forgot_screen_2.dart
import 'dart:async';
import 'package:flutter/material.dart';
import 'forgot_screen_3.dart'; // new reset screen

class ForgotScreen2 extends StatefulWidget {
  const ForgotScreen2({super.key});

  @override
  State<ForgotScreen2> createState() => _ForgotScreen2State();
}

class _ForgotScreen2State extends State<ForgotScreen2> with TickerProviderStateMixin {
  static const Color screenBg = Colors.white;
  static const Color brandYellow = Color(0xFFFFD400);

  final TextEditingController _d1 = TextEditingController();
  final TextEditingController _d2 = TextEditingController();
  final TextEditingController _d3 = TextEditingController();
  final TextEditingController _d4 = TextEditingController();

  final FocusNode _f1 = FocusNode();
  final FocusNode _f2 = FocusNode();
  final FocusNode _f3 = FocusNode();
  final FocusNode _f4 = FocusNode();

  bool _isVerifying = false;

  // Resend cooldown
  int _resendSeconds = 0;
  Timer? _resendTimer;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => FocusScope.of(context).requestFocus(_f1));
  }

  @override
  void dispose() {
    _d1.dispose();
    _d2.dispose();
    _d3.dispose();
    _d4.dispose();
    _f1.dispose();
    _f2.dispose();
    _f3.dispose();
    _f4.dispose();
    _resendTimer?.cancel();
    super.dispose();
  }

  void _showTopToast(String message,
      {Duration duration = const Duration(seconds: 2), Color? bgColor}) {
    final overlay = Overlay.of(context);
    if (overlay == null) return;

    final topPadding = MediaQuery.of(context).padding.top;
    final controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 280));
    final animation = CurvedAnimation(parent: controller, curve: Curves.easeOut);

    OverlayEntry? entry;
    entry = OverlayEntry(
      builder: (context) {
        return Positioned(
          top: 10.0 + topPadding,
          left: 20,
          right: 20,
          child: Material(
            color: Colors.transparent,
            child: SlideTransition(
              position: Tween<Offset>(begin: const Offset(0, -0.3), end: Offset.zero).animate(animation),
              child: FadeTransition(
                opacity: animation,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  decoration: BoxDecoration(
                    color: bgColor ?? brandYellow.withOpacity(0.14),
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.08),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.info_outline, size: 20),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(message, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
                      ),
                      GestureDetector(
                        onTap: () async {
                          await controller.reverse();
                          entry?.remove();
                        },
                        child: const Padding(
                          padding: EdgeInsets.only(left: 8.0),
                          child: Icon(Icons.close, size: 18),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );

    overlay.insert(entry);
    controller.forward();

    Timer(duration, () async {
      if (controller.status == AnimationStatus.dismissed) return;
      await controller.reverse();
      try {
        entry?.remove();
      } catch (_) {}
      controller.dispose();
    });
  }

  void _onResend() {
    if (_resendSeconds > 0) return;
    _showTopToast('Verification email resent', bgColor: brandYellow.withOpacity(0.16));
    setState(() => _resendSeconds = 30);
    _resendTimer?.cancel();
    _resendTimer = Timer.periodic(const Duration(seconds: 1), (t) {
      setState(() {
        _resendSeconds = _resendSeconds - 1;
        if (_resendSeconds <= 0) {
          _resendSeconds = 0;
          t.cancel();
        }
      });
    });
  }

  void _onDigitChanged(String value, int index) {
    if (value.isNotEmpty) {
      switch (index) {
        case 1:
          FocusScope.of(context).requestFocus(_f2);
          break;
        case 2:
          FocusScope.of(context).requestFocus(_f3);
          break;
        case 3:
          FocusScope.of(context).requestFocus(_f4);
          break;
        case 4:
          FocusScope.of(context).unfocus();
          break;
      }
    } else {
      switch (index) {
        case 2:
          FocusScope.of(context).requestFocus(_f1);
          break;
        case 3:
          FocusScope.of(context).requestFocus(_f2);
          break;
        case 4:
          FocusScope.of(context).requestFocus(_f3);
          break;
        default:
          break;
      }
    }
  }

  void _verifyCode() async {
    if (_d1.text.isEmpty || _d2.text.isEmpty || _d3.text.isEmpty || _d4.text.isEmpty) {
      _showTopToast('Please enter the 4 digit code', bgColor: Colors.redAccent.withOpacity(0.12));
      return;
    }

    final code = '${_d1.text}${_d2.text}${_d3.text}${_d4.text}';
    // you can use 'code' for real verification

    setState(() => _isVerifying = true);
    await Future.delayed(const Duration(milliseconds: 700));
    if (!mounted) return;
    setState(() => _isVerifying = false);

    // Navigate to the new reset password screen (without showing toast)
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const ForgotScreen3()),
    );
  }

  Widget _codeBox(TextEditingController controller, FocusNode node, FocusNode? next, int index) {
    return SizedBox(
      width: 58,
      height: 58,
      child: TextField(
        controller: controller,
        focusNode: node,
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        maxLength: 1,
        style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
        decoration: InputDecoration(
          counterText: '',
          filled: true,
          fillColor: Colors.white,
          contentPadding: EdgeInsets.zero,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: Colors.grey.shade300, width: 2),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: brandYellow, width: 2),
          ),
        ),
        onChanged: (v) {
          if (v.length > 1) {
            controller.text = v.substring(0, 1);
          }
          _onDigitChanged(controller.text, index);
          if (controller.text.isNotEmpty && next != null) {
            FocusScope.of(context).requestFocus(next);
          }
        },
        onSubmitted: (_) {
          if (next != null) FocusScope.of(context).requestFocus(next);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: screenBg,
      body: SafeArea(
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Column(
                children: [
                  Align(
                    alignment: Alignment.topLeft,
                    child: Padding(
                      padding: const EdgeInsets.only(top: 8.0),
                      child: InkWell(
                        onTap: () => Navigator.of(context).maybePop(),
                        borderRadius: BorderRadius.circular(20),
                        child: Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: Colors.grey.shade200,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.arrow_back, color: Colors.black87),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Check your Email',
                      style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'We have sent a 4 digit code on your email\nenter it',
                      style: TextStyle(fontSize: 13, color: Colors.black54),
                    ),
                  ),
                  const SizedBox(height: 28),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _codeBox(_d1, _f1, _f2, 1),
                      _codeBox(_d2, _f2, _f3, 2),
                      _codeBox(_d3, _f3, _f4, 3),
                      _codeBox(_d4, _f4, null, 4),
                    ],
                  ),
                  const SizedBox(height: 28),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text("Haven't got a mail yet? "),
                      GestureDetector(
                        onTap: _resendSeconds == 0 ? _onResend : null,
                        child: Text(
                          _resendSeconds == 0 ? 'Resend email' : 'Resend in ${_resendSeconds}s',
                          style: TextStyle(
                              color: _resendSeconds == 0 ? brandYellow : Colors.black38,
                              fontWeight: FontWeight.w700),
                        ),
                      ),
                    ],
                  ),
                  const Expanded(child: SizedBox()),
                ],
              ),
            ),
            Positioned(
              left: 20,
              right: 20,
              bottom: 18,
              child: SizedBox(
                height: 52,
                child: ElevatedButton(
                  onPressed: _isVerifying ? null : _verifyCode,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: brandYellow,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 2,
                  ),
                  child: _isVerifying
                      ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                      : const Text(
                    'Verify Code',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
