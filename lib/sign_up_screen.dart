import 'package:flutter/material.dart';
import 'sign_in_screen.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  static const Color _teal = Color(0xFF2ED9B9);
  static const Color _textTitle = Color(0xFF212121);
  static const Color _textBody = Color(0xFF616161);
  static const Color _line = Color(0xFFBDBDBD);

  final _firstName = TextEditingController(text: '');
  final _lastName = TextEditingController(text: '');
  final _country = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _confirm = TextEditingController(text: '');

  var _isTraveler = true;
  bool _submitting = false;

  final _fnFocus = FocusNode();
  final _lnFocus = FocusNode();
  final _countryFocus = FocusNode();
  final _emailFocus = FocusNode();
  final _passwordFocus = FocusNode();
  final _confirmFocus = FocusNode();

  @override
  void dispose() {
    _firstName.dispose();
    _lastName.dispose();
    _country.dispose();
    _email.dispose();
    _password.dispose();
    _confirm.dispose();
    _fnFocus.dispose();
    _lnFocus.dispose();
    _countryFocus.dispose();
    _emailFocus.dispose();
    _passwordFocus.dispose();
    _confirmFocus.dispose();
    super.dispose();
  }

  void _showToast(String message) {
    final messenger = ScaffoldMessenger.of(context);
    messenger.clearSnackBars();
    messenger.showSnackBar(
      SnackBar(
        content: Text(message),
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

    final first = _firstName.text.trim();
    final last = _lastName.text.trim();
    final country = _country.text.trim();
    final email = _email.text.trim();
    final pass = _password.text;
    final confirm = _confirm.text;

    if (first.isEmpty) {
      _showToast('Please enter First Name');
      _fnFocus.requestFocus();
      return;
    }
    if (last.isEmpty) {
      _showToast('Please enter Last Name');
      _lnFocus.requestFocus();
      return;
    }
    if (country.isEmpty) {
      _showToast('Please select Country');
      _countryFocus.requestFocus();
      return;
    }
    if (!_isValidEmail(email)) {
      _showToast('Please enter a valid Email');
      _emailFocus.requestFocus();
      return;
    }
    if (pass.trim().length < 6) {
      _showToast('Password must be at least 6 letters');
      _passwordFocus.requestFocus();
      return;
    }
    if (confirm != pass) {
      _showToast('Confirm Password does not match');
      _confirmFocus.requestFocus();
      return;
    }

    setState(() => _submitting = true);
    try {
      // Demo: mô phỏng gọi API đăng ký
      await Future<void>.delayed(const Duration(milliseconds: 550));

      final role = _isTraveler ? 'Traveler' : 'Guide';
      _showToast('Signed up as $role: $first $last');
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
            // Nội dung form (không dùng Positioned.fill để tránh trắng trơn trên web)
            Padding(
              padding: EdgeInsets.only(top: headerH - 14),
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 14),
                    Text(
                      'Sign Up',
                      style: const TextStyle(
                        fontSize: 34,
                        fontWeight: FontWeight.bold,
                        color: _textTitle,
                        height: 1.0,
                      ),
                    ),
                    const SizedBox(height: 18),
                    Row(
                      children: [
                        _RoleOption(
                          label: 'Traveler',
                          selected: _isTraveler,
                          onTap: () => setState(() => _isTraveler = true),
                        ),
                        const SizedBox(width: 28),
                        _RoleOption(
                          label: 'Guide',
                          selected: !_isTraveler,
                          onTap: () => setState(() => _isTraveler = false),
                        ),
                      ],
                    ),
                    const SizedBox(height: 18),
                    Row(
                      children: [
                        Expanded(
                          child: _LabeledField(
                            label: 'First Name',
                            controller: _firstName,
                            hintText: '',
                            focusNode: _fnFocus,
                            textInputAction: TextInputAction.next,
                            onSubmitted: (_) => _lnFocus.requestFocus(),
                          ),
                        ),
                        const SizedBox(width: 24),
                        Expanded(
                          child: _LabeledField(
                            label: 'Last Name',
                            controller: _lastName,
                            hintText: '',
                            focusNode: _lnFocus,
                            textInputAction: TextInputAction.next,
                            onSubmitted: (_) => _countryFocus.requestFocus(),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 18),
                    _LabeledField(
                      label: 'Country',
                      controller: _country,
                      hintText: 'Country',
                      focusNode: _countryFocus,
                      textInputAction: TextInputAction.next,
                      onSubmitted: (_) => _emailFocus.requestFocus(),
                    ),
                    const SizedBox(height: 18),
                    _LabeledField(
                      label: 'Email',
                      controller: _email,
                      hintText: 'Type email',
                      keyboardType: TextInputType.emailAddress,
                      focusNode: _emailFocus,
                      textInputAction: TextInputAction.next,
                      onSubmitted: (_) => _passwordFocus.requestFocus(),
                    ),
                    const SizedBox(height: 18),
                    _LabeledField(
                      label: 'Password',
                      controller: _password,
                      hintText: 'Type password',
                      obscureText: true,
                      focusNode: _passwordFocus,
                      textInputAction: TextInputAction.next,
                      onSubmitted: (_) => _confirmFocus.requestFocus(),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Password has more than 6 letters',
                      style: TextStyle(fontSize: 12, color: _textBody),
                    ),
                    const SizedBox(height: 18),
                    _LabeledField(
                      label: 'Confirm Password',
                      controller: _confirm,
                      hintText: '',
                      obscureText: true,
                      focusNode: _confirmFocus,
                      textInputAction: TextInputAction.done,
                      onSubmitted: (_) => _submit(),
                    ),
                    const SizedBox(height: 18),
                    Center(
                      child: Wrap(
                        alignment: WrapAlignment.center,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          const Text(
                            'By Signing Up, you agree to our ',
                            style: TextStyle(fontSize: 12, color: _textBody),
                          ),
                          GestureDetector(
                            onTap: () {},
                            behavior: HitTestBehavior.opaque,
                            child: const Text(
                              'Terms & Conditions',
                              style: TextStyle(color: _teal, fontWeight: FontWeight.w600, fontSize: 12),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),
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
                                'SIGN UP',
                                style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, letterSpacing: 0.5),
                              ),
                      ),
                    ),
                    const SizedBox(height: 18),
                    Center(
                      child: Wrap(
                        alignment: WrapAlignment.center,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          const Text(
                            'Already have an account? ',
                            style: TextStyle(fontSize: 13, color: _textBody),
                          ),
                          GestureDetector(
                            onTap: () {
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (context) => const SignInScreen(),
                                ),
                              );
                            },
                            behavior: HitTestBehavior.opaque,
                            child: const Text(
                              'Sign In',
                              style: TextStyle(fontSize: 13, color: _teal, fontWeight: FontWeight.w600),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 10),
                    // Đảm bảo có khoảng trống dưới cùng để không bị che trên web/mobile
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

class _RoleOption extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _RoleOption({required this.label, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Row(
        children: [
          Container(
            width: 20,
            height: 20,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: selected ? const Color(0xFF2ED9B9) : const Color(0xFF757575),
                width: 2,
              ),
            ),
            child: selected
                ? Center(
                    child: Container(
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color(0xFF2ED9B9),
                      ),
                    ),
                  )
                : null,
          ),
          const SizedBox(width: 10),
          Text(
            label,
            style: const TextStyle(fontSize: 16, color: Color(0xFF212121), fontWeight: FontWeight.w500),
          ),
        ],
      ),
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
    // Đường bay nét đứt đơn giản, mờ như trong ảnh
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

