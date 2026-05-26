import 'package:flutter/material.dart';
import 'sign_up_screen.dart';

class OnboardingScreen3 extends StatelessWidget {
  const OnboardingScreen3({super.key});

  static const Color _teal = Color(0xFF00C2A0);
  static const Color _textTitle = Color(0xFF212121);
  static const Color _textDesc = Color(0xFF616161);

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final topSectionHeight = size.height * 0.65;
    final horizontalPadding = 24.0;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // Phần minh họa: Group 177.png (teal, nữ, form vàng, bong bóng chat, mây)
          SizedBox(
            height: topSectionHeight,
            width: size.width,
            child: ClipRect(
              clipBehavior: Clip.hardEdge,
              child: Image.asset(
                'lib/media/Group 177.png',
                fit: BoxFit.contain,
                alignment: Alignment(0.5, 1.0),
                errorBuilder: (_, __, ___) => Container(
                  color: const Color(0xFF00C2A0),
                  child: const Center(child: Text('Group 177', style: TextStyle(color: Colors.white))),
                ),
              ),
            ),
          ),
          // Phần chữ và nút
          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
              child: Column(
                children: [
                  const SizedBox(height: 20),
                  Text(
                    'Create a trip and get offers',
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
                    'Fellow4U helps you save time and get offers from hundred local guides that suit your trip.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: _textDesc,
                      fontSize: 14,
                      height: 1.4,
                      fontWeight: FontWeight.normal,
                    ),
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.of(context).pushReplacement(
                          MaterialPageRoute(
                            builder: (context) => const SignUpScreen(),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _teal,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 20),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 0,
                      ),
                      child: const Text(
                        'GET STARTED',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
