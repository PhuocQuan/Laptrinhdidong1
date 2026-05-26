import 'package:flutter/material.dart';
import 'onboarding_screen_3.dart';

class OnboardingScreen2 extends StatelessWidget {
  const OnboardingScreen2({super.key});

  static const Color _teal = Color(0xFF2ED9B9);
  static const Color _textTitle = Color(0xFF2D303F);
  static const Color _textDesc = Color(0xFF5B5E67);
  static const Color _skipColor = Color(0xFF5B5E67);

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final topSectionHeight = size.height * 0.5;
    final horizontalPadding = 24.0;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // Phần màu xanh to: dùng Vector 8.png (hình teal sóng), đáy tới giữa màn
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
                  'lib/media/Vector 8.png',
                  fit: BoxFit.contain,
                  alignment: Alignment(0.5, 1.0),
                  errorBuilder: (_, __, ___) => CustomPaint(
                    painter: _TealWavePainter(),
                    size: Size(size.width, topSectionHeight),
                  ),
                ),
              ),
            ),
          ),
          // Đám mây: góc trên PHẢI - Vector 5.png
          Positioned(
            top: 24,
            right: 16,
            child: Image.asset(
              'lib/media/Vector 5.png',
              width: 56,
              height: 28,
              fit: BoxFit.contain,
              errorBuilder: (_, __, ___) => const SizedBox(width: 56, height: 28),
            ),
          ),
          // Hai thẻ vàng (Group 98, 99) gần nhau, hơi nghiêng vào nhau, có khe nhỏ giữa
          Positioned(
            top: topSectionHeight * 0.08,
            left: 0,
            right: 0,
            height: topSectionHeight * 0.4,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Transform.rotate(
                  angle: -0.12,
                  child: Image.asset(
                    'lib/media/Group 98.png',
                    height: topSectionHeight * 0.28,
                    fit: BoxFit.contain,
                    errorBuilder: (_, __, ___) => _CardPlaceholder(),
                  ),
                ),
                const SizedBox(width: 10),
                Transform.rotate(
                  angle: 0.1,
                  child: Image.asset(
                    'lib/media/Group 99.png',
                    height: topSectionHeight * 0.28,
                    fit: BoxFit.contain,
                    errorBuilder: (_, __, ___) => _CardPlaceholder(),
                  ),
                ),
              ],
            ),
          ),
          // Nhân vật nữ (Group 101) - giữa, từ phía sau, tay vươn lên
          Positioned(
            top: topSectionHeight * 0.22,
            left: 0,
            right: 0,
            height: topSectionHeight * 0.78,
            child: Center(
              child: Image.asset(
                'lib/media/Group 101.png',
                height: topSectionHeight * 0.55,
                fit: BoxFit.contain,
                errorBuilder: (_, __, ___) => _WomanPlaceholder(),
              ),
            ),
          ),
          // Phần dưới: chữ trắng, tiêu đề, mô tả, chỉ báo trang, SKIP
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
                        'Many tours around the world',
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
                        'Lorem Ipsum is simply dummy text of the printing and typesetting industry.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: _textDesc,
                          fontSize: 14,
                          height: 1.4,
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                      const SizedBox(height: 28),
                      // Thanh phân trang giống onboarding_screen.dart (trang 2 active)
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _PageBar(active: false),
                          const SizedBox(width: 6),
                          _PageBar(active: true),
                          const SizedBox(width: 6),
                          GestureDetector(
                            onTap: () {
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (context) => const OnboardingScreen3(),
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
                                  builder: (context) => const OnboardingScreen3(),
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
                            onTap: () => Navigator.of(context).popUntil((route) => route.isFirst),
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

class _TealWavePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF2ED9B9)
      ..style = PaintingStyle.fill;

    final w = size.width;
    final h = size.height;
    final path = Path();

    path.moveTo(0, 0);
    path.lineTo(w, 0);
    path.lineTo(w, h);
    path.quadraticBezierTo(w * 0.7, h * 0.92, w * 0.5, h);
    path.quadraticBezierTo(w * 0.3, h * 0.92, 0, h * 0.96);
    path.lineTo(0, 0);
    path.close();

    canvas.drawPath(path, paint);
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

class _CardPlaceholder extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 80,
      height: 100,
      decoration: BoxDecoration(
        color: const Color(0xFFF5C531),
        borderRadius: BorderRadius.circular(12),
      ),
    );
  }
}

class _WomanPlaceholder extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: const BoxDecoration(
            color: Color(0xFFE8D5C4),
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(height: 4),
        Container(
          width: 48,
          height: 60,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        Container(
          width: 56,
          height: 24,
          margin: const EdgeInsets.only(top: 2),
          decoration: BoxDecoration(
            color: const Color(0xFFF5C531),
            borderRadius: BorderRadius.circular(6),
          ),
        ),
      ],
    );
  }
}
