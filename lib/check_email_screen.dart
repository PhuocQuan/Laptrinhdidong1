import 'package:flutter/material.dart';
import 'sign_in_screen.dart';

class CheckEmailScreen extends StatelessWidget {
  const CheckEmailScreen({super.key});

  static const Color _teal = Color(0xFF2ED9B9);
  static const Color _textTitle = Color(0xFF212121);
  static const Color _textBody = Color(0xFF616161);

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 32, 24, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Check Email',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: _textTitle,
                  height: 1.1,
                ),
              ),
              const SizedBox(height: 18),
              const Text(
                'Please check your email for the instructions on\nhow to reset your password.',
                style: TextStyle(
                  fontSize: 14,
                  color: _textBody,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 40),
              Center(
                child: Image.asset(
                  'lib/media/envelope.png',
                  width: size.width * 0.45,
                  fit: BoxFit.contain,
                ),
              ),
              const Spacer(),
              Center(
                child: Wrap(
                  alignment: WrapAlignment.center,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    const Text(
                      'Back to ',
                      style: TextStyle(fontSize: 13, color: _textBody),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.of(context).pushAndRemoveUntil(
                          MaterialPageRoute(
                            builder: (context) => const SignInScreen(),
                          ),
                          (route) => false,
                        );
                      },
                      behavior: HitTestBehavior.opaque,
                      child: const Text(
                        'Sign In',
                        style: TextStyle(
                          fontSize: 13,
                          color: _teal,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: MediaQuery.of(context).padding.bottom),
            ],
          ),
        ),
      ),
    );
  }
}

