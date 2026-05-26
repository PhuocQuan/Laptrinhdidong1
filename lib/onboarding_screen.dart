import 'package:flutter/material.dart';
import 'onboarding_screen_2.dart';
import 'sign_up_screen.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  static const Color _teal = Color(0xFF2ED9B9);
  static const Color _cloudBlue = Color(0xFFB2EBF2);
  static const Color _textTitle = Color(0xFF212121);
  static const Color _textDesc = Color(0xFF616161);
  static const Color _barInactive = Color(0xFFE0E0E0);
  static const Color _skipColor = Color(0xFF424242);

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    // Vector 7 chỉ tới giữa màn hình (50%), không tràn viền
    final topSectionHeight = size.height * 0.5;
    final horizontalPadding = 24.0;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // Vector 7: thu nhỏ, đáy hình dừng ở giữa màn, fit contain để không tràn
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: topSectionHeight,
            child: ClipRect(
              clipBehavior: Clip.hardEdge,
              child: SizedBox(
                width: size.width,
                height: topSectionHeight,
                child: Image.asset(
                  'lib/media/Vector 7.png',
                  fit: BoxFit.contain,
                  alignment: Alignment(0.5, 1.0),
                  errorBuilder: (_, __, ___) => CustomPaint(
                    painter: _TealWavyPainter(),
                    size: Size(size.width, topSectionHeight),
                  ),
                ),
              ),
            ),
          ),
          // Đám mây: dùng Vector 5.png, góc trên trái chồng lên teal
          Positioned(
            top: 24,
            left: 12,
            child: Image.asset(
              'lib/media/Vector 5.png',
              width: 56,
              height: 28,
              fit: BoxFit.contain,
              errorBuilder: (_, __, ___) => _CloudWidget(),
            ),
          ),
          // Hai nhân vật phóng to, vẫn nằm trong vùng Vector 7 (trên nửa màn)
          Positioned(
            top: topSectionHeight * 0.12,
            left: 0,
            right: 0,
            height: topSectionHeight * 0.78,
            child: Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset(
                    'lib/media/Group 108.png',
                    height: topSectionHeight * 0.52,
                    fit: BoxFit.contain,
                    errorBuilder: (_, __, ___) => _CharacterPlaceholder(isMale: false),
                  ),
                  SizedBox(width: size.width * 0.02),
                  Image.asset(
                    'lib/media/Group 107.png',
                    height: topSectionHeight * 0.52,
                    fit: BoxFit.contain,
                    errorBuilder: (_, __, ___) => _CharacterPlaceholder(isMale: true),
                  ),
                ],
              ),
            ),
          ),
          // Phần dưới: nền trắng, tiêu đề và mô tả căn giữa như mẫu
          Column(
            children: [
              SizedBox(height: topSectionHeight),
              Expanded(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
                  child: Column(
                    children: [
                      const SizedBox(height: 28),
                      Text(
                        'Find a local guide easily',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: _textTitle,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          height: 1.25,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'With Fellow4U, you can find a local guide for you trip easily and explore as the way you want.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: _textDesc,
                          fontSize: 14,
                          height: 1.4,
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                      const SizedBox(height: 28),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _PageBar(active: true),
                          const SizedBox(width: 6),
                          GestureDetector(
                            onTap: () {
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (context) => const OnboardingScreen2(),
                                ),
                              );
                            },
                            child: _PageBar(active: false),
                          ),
                          const SizedBox(width: 6),
                          GestureDetector(
                            onTap: () {
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (context) => const OnboardingScreen2(),
                                ),
                              );
                            },
                            child: _PageBar(active: false),
                          ),
                        ],
                      ),
                      const Spacer(),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          GestureDetector(
                            onTap: () {
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (context) => const OnboardingScreen2(),
                                ),
                              );
                            },
                            behavior: HitTestBehavior.opaque,
                            child: Padding(
                              padding: const EdgeInsets.only(left: 4, bottom: 24),
                              child: Text(
                                'Next',
                                style: TextStyle(
                                  color: _teal,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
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
                            child: Padding(
                              padding: const EdgeInsets.only(right: 4, bottom: 24),
                              child: Text(
                                'SKIP',
                                style: TextStyle(
                                  color: _skipColor,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  letterSpacing: 0.3,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _TealWavyPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF2ED9B9)
      ..style = PaintingStyle.fill;

    final path = Path();
    final w = size.width;
    final h = size.height;

    path.moveTo(0, 0);
    path.lineTo(w, 0);
    path.lineTo(w, h);
    path.quadraticBezierTo(w * 0.7, h * 0.85, w * 0.4, h * 0.92);
    path.quadraticBezierTo(w * 0.1, h * 1.0, 0, h * 0.88);
    path.lineTo(0, 0);
    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _CloudWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: const Size(48, 24),
      painter: _CloudPainter(),
    );
  }
}

class _CloudPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFB2EBF2)
      ..style = PaintingStyle.fill;

    final r = size.height / 2;
    canvas.drawCircle(Offset(r, r), r * 0.95, paint);
    canvas.drawCircle(Offset(r * 2.1, r), r * 1.0, paint);
    canvas.drawCircle(Offset(r * 1.45, r * 0.55), r * 1.05, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _PageBar extends StatelessWidget {
  final bool active;

  const _PageBar({required this.active});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: active ? 24 : 8,
      height: 6,
      decoration: BoxDecoration(
        color: active ? const Color(0xFF2ED9B9) : const Color(0xFFE0E0E0),
        borderRadius: BorderRadius.circular(3),
      ),
    );
  }
}

class _CharacterPlaceholder extends StatelessWidget {
  final bool isMale;

  const _CharacterPlaceholder({required this.isMale});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 32,
          height: 32,
          decoration: const BoxDecoration(
            color: Color(0xFFE8D5C4),
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(height: 4),
        Container(
          width: isMale ? 44 : 40,
          height: 48,
          decoration: BoxDecoration(
            color: isMale ? const Color(0xFF2ED9B9) : const Color(0xFFFFD54F),
            borderRadius: BorderRadius.circular(6),
          ),
          child: isMale
              ? Align(
                  alignment: Alignment.topCenter,
                  child: Container(
                    margin: const EdgeInsets.only(top: 6),
                    width: 36,
                    height: 22,
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFD54F),
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                )
              : null,
        ),
      ],
    );
  }
}
