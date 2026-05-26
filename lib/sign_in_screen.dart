import 'package:flutter/material.dart';
import 'sign_up_screen.dart';
import 'forgot_password_screen.dart';
import 'explore_screen.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  static const Color _teal = Color(0xFF2ED9B9);
  static const Color _textTitle = Color(0xFF212121);
  static const Color _textBody = Color(0xFF616161);
  static const Color _line = Color(0xFFBDBDBD);

  final _email = TextEditingController(text: '');
  final _password = TextEditingController(text: '');

  final _emailFocus = FocusNode();
  final _passwordFocus = FocusNode();

  bool _submitting = false;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    _emailFocus.dispose();
    _passwordFocus.dispose();
    super.dispose();
  }

  void _toast(String msg) {
    final m = ScaffoldMessenger.of(context);
    m.clearSnackBars();
    m.showSnackBar(
      SnackBar(
        content: Text(msg),
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  bool _isValidEmail(String value) {
    final v = value.trim();
    if (v.isEmpty) return false;
    final regex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
    return regex.hasMatch(v);
  }

  Future<void> _submit() async {
    if (_submitting) return;
    FocusScope.of(context).unfocus();

    final email = _email.text.trim();
    final pass = _password.text;

    if (!_isValidEmail(email)) {
      _toast('Please enter a valid Email');
      _emailFocus.requestFocus();
      return;
    }
    if (pass.trim().isEmpty) {
      _toast('Please enter Password');
      _passwordFocus.requestFocus();
      return;
    }

    setState(() => _submitting = true);
    try {
      await Future<void>.delayed(const Duration(milliseconds: 450));
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (context) => const ExploreScreen(),
        ),
      );
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final headerH = size.height * 0.23;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Stack(
          children: [
            // Header xanh cong
            SizedBox(
              height: headerH,
              width: double.infinity,
              child: CustomPaint(
                painter: _HeaderPainter(),
              ),
            ),
            // Icon app góc trên trái
            Positioned(
              top: 16,
              left: 16,
              child: Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: Image.asset(
                    'lib/media/Group 3.png',
                    width: 26,
                    height: 26,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ),
            // Mây + máy bay + đường bay
            Positioned(
              top: 18,
              right: 18,
              child: Opacity(
                opacity: 0.5,
                child: Image.asset(
                  'lib/media/Vector.png',
                  width: 56,
                  height: 56,
                  fit: BoxFit.contain,
                ),
              ),
            ),
            Positioned(
              top: 44,
              left: size.width * 0.42,
              child: Opacity(
                opacity: 0.55,
                child: Image.asset(
                  'lib/media/Vector 6.png',
                  width: 56,
                  height: 28,
                  fit: BoxFit.contain,
                ),
              ),
            ),
            Positioned(
              top: 52,
              left: size.width * 0.18,
              child: Opacity(
                opacity: 0.25,
                child: Image.asset(
                  'lib/media/Vector 6.png',
                  width: 84,
                  height: 40,
                  fit: BoxFit.contain,
                ),
              ),
            ),
            Positioned.fill(
              top: 0,
              child: IgnorePointer(
                child: CustomPaint(
                  painter: _DottedPathPainter(headerHeight: headerH),
                ),
              ),
            ),
            // Nội dung
            Padding(
              padding: EdgeInsets.only(top: headerH - 14),
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 14),
                    const Text(
                      'Sign In',
                      style: TextStyle(
                        fontSize: 34,
                        fontWeight: FontWeight.bold,
                        color: _textTitle,
                        height: 1.0,
                      ),
                    ),
                    const SizedBox(height: 18),
                    const Text(
                      'Welcome back, Phuoc Quan',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w500,
                        color: _teal,
                        height: 1.1,
                      ),
                    ),
                    const SizedBox(height: 34),
                    _LabeledField(
                      label: 'Email',
                      controller: _email,
                      hintText: '',
                      focusNode: _emailFocus,
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.next,
                      onSubmitted: (_) => _passwordFocus.requestFocus(),
                    ),
                    const SizedBox(height: 22),
                    _LabeledField(
                      label: 'Password',
                      controller: _password,
                      hintText: '',
                      focusNode: _passwordFocus,
                      obscureText: true,
                      textInputAction: TextInputAction.done,
                      onSubmitted: (_) => _submit(),
                    ),
                    const SizedBox(height: 16),
                    GestureDetector(
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => const ForgotPasswordScreen(),
                          ),
                        );
                      },
                      behavior: HitTestBehavior.opaque,
                      child: const Text(
                        'Forgot Password',
                        style: TextStyle(fontSize: 14, color: _textBody),
                      ),
                    ),
                    const SizedBox(height: 28),
                    SizedBox(
                      width: double.infinity,
                      height: 56,
                      child: ElevatedButton(
                        onPressed: _submitting ? null : _submit,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: _teal,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          elevation: 0,
                        ),
                        child: _submitting
                            ? const SizedBox(
                                width: 18,
                                height: 18,
                                child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                              )
                            : const Text(
                                'SIGN IN',
                                style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, letterSpacing: 0.5),
                              ),
                      ),
                    ),
                    const SizedBox(height: 32),
                    const Center(
                      child: Text(
                        'or sign in with',
                        style: TextStyle(fontSize: 13, color: _textBody),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        _SocialSquare(
                          bg: Color(0xFF2D62D0),
                          child: Text('f', style: TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.w700)),
                        ),
                        SizedBox(width: 18),
                        _SocialSquare(
                          bg: Color(0xFFFFD400),
                          child: Text('TALK', style: TextStyle(color: Colors.black, fontSize: 12, fontWeight: FontWeight.w700)),
                        ),
                        SizedBox(width: 18),
                        _SocialSquare(
                          bg: Color(0xFF1EC800),
                          child: Text('LINE', style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w800)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 18),
                    Center(
                      child: Wrap(
                        alignment: WrapAlignment.center,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          const Text(
                            "Don't have an account? ",
                            style: TextStyle(fontSize: 13, color: _textBody),
                          ),
                          GestureDetector(
                            onTap: () {
                              Navigator.of(context).pushReplacement(
                                MaterialPageRoute(
                                  builder: (context) => const SignUpScreen(),
                                ),
                              );
                            },
                            behavior: HitTestBehavior.opaque,
                            child: const Text(
                              'Sign Up',
                              style: TextStyle(fontSize: 13, color: _teal, fontWeight: FontWeight.w600),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 8),
                    SizedBox(height: MediaQuery.of(context).padding.bottom),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SocialSquare extends StatelessWidget {
  final Color bg;
  final Widget child;

  const _SocialSquare({required this.bg, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 54,
      height: 54,
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(10),
      ),
      alignment: Alignment.center,
      child: child,
    );
  }
}

class _LabeledField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final String hintText;
  final bool obscureText;
  final TextInputType? keyboardType;
  final FocusNode? focusNode;
  final TextInputAction? textInputAction;
  final ValueChanged<String>? onSubmitted;

  const _LabeledField({
    required this.label,
    required this.controller,
    required this.hintText,
    this.obscureText = false,
    this.keyboardType,
    this.focusNode,
    this.textInputAction,
    this.onSubmitted,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 14, color: Color(0xFF212121), fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 6),
        TextField(
          controller: controller,
          obscureText: obscureText,
          keyboardType: keyboardType,
          focusNode: focusNode,
          textInputAction: textInputAction,
          onSubmitted: onSubmitted,
          style: const TextStyle(fontSize: 16, color: Color(0xFF212121)),
          decoration: InputDecoration(
            hintText: hintText.isEmpty ? null : hintText,
            hintStyle: const TextStyle(color: Color(0xFF9E9E9E)),
            isDense: true,
            contentPadding: const EdgeInsets.symmetric(vertical: 10),
            enabledBorder: const UnderlineInputBorder(
              borderSide: BorderSide(color: Color(0xFFBDBDBD), width: 1),
            ),
            focusedBorder: const UnderlineInputBorder(
              borderSide: BorderSide(color: Color(0xFFBDBDBD), width: 1),
            ),
          ),
        ),
      ],
    );
  }
}

class _HeaderPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = const Color(0xFF2ED9B9);
    final w = size.width;
    final h = size.height;

    final path = Path()
      ..moveTo(0, 0)
      ..lineTo(w, 0)
      ..lineTo(w, h * 0.72)
      ..quadraticBezierTo(w * 0.55, h * 0.9, 0, h * 0.78)
      ..close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _DottedPathPainter extends CustomPainter {
  final double headerHeight;

  const _DottedPathPainter({required this.headerHeight});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF1AAE98).withOpacity(0.6)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;

    final path = Path();
    path.moveTo(size.width * 0.2, headerHeight * 0.55);
    path.cubicTo(
      size.width * 0.32,
      headerHeight * 0.3,
      size.width * 0.55,
      headerHeight * 0.62,
      size.width * 0.78,
      headerHeight * 0.35,
    );

    const dash = 6.0;
    const gap = 6.0;
    for (final metric in path.computeMetrics()) {
      var dist = 0.0;
      while (dist < metric.length) {
        final len = (dist + dash < metric.length) ? dash : (metric.length - dist);
        canvas.drawPath(metric.extractPath(dist, dist + len), paint);
        dist += dash + gap;
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

