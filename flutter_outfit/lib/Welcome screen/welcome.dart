import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_outfit/Register/register.dart';
import 'package:flutter_outfit/login/login.dart';

class LoomaOnboardingScreen extends StatelessWidget {
  const LoomaOnboardingScreen({
    super.key,
    required this.heroImageUrl,
    this.onSignIn,
    this.onCreateAccount,
    this.onTermsTap,
    this.onPrivacyTap,
  });

  final String heroImageUrl;
  final VoidCallback? onSignIn;
  final VoidCallback? onCreateAccount;
  final VoidCallback? onTermsTap;
  final VoidCallback? onPrivacyTap;

  static const Color _bgColor = Color(0xFFF6F7F4);
  static const Color _primaryGreen = Color(0xFF1F422D);
  static const Color _textDark = Color(0xFF1A1C19);
  static const Color _textMuted = Color(0xFF5F635E);
  static const Color _borderLight = Color(0xFFDDE1DA);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Top bar: Hanger + Looma on left, AI Styling pill on right
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      const Icon(
                        Icons.checkroom_outlined,
                        size: 20,
                        color: _primaryGreen,
                      ),
                      const SizedBox(width: 6),
                      const Text(
                        'Looma',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                          color: _textDark,
                          letterSpacing: -0.2,
                        ),
                      ),
                    ],
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: _borderLight),
                    ),
                    child: const Text(
                      'AI Styling',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: _textDark,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 18),

              // Rounded hero network image
              Expanded(
                flex: 6,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Image.network(
                    heroImageUrl,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    alignment: Alignment.topCenter,
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) return child;
                      return Container(
                        color: const Color(0xFFE8ECE5),
                        alignment: Alignment.center,
                        child: const CircularProgressIndicator(
                          color: _primaryGreen,
                          strokeWidth: 2.5,
                        ),
                      );
                    },
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: const Color(0xFFE8ECE5),
                        alignment: Alignment.center,
                        child: const Icon(
                          Icons.broken_image_outlined,
                          size: 40,
                          color: _textMuted,
                        ),
                      );
                    },
                  ),
                ),
              ),

              const SizedBox(height: 22),

              // Headline & subtitle
              const Text(
                'Your personal stylist,\nright in your pocket.',
                style: TextStyle(
                  fontSize: 30,
                  height: 1.15,
                  fontWeight: FontWeight.w700,
                  color: _textDark,
                  letterSpacing: -0.6,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Detect outfits effortlessly, remix pieces you love, and discover looks made for your wardrobe.',
                style: TextStyle(
                  fontSize: 14,
                  height: 1.45,
                  color: _textMuted,
                ),
              ),

              const Spacer(),

              // Primary CTA: Sign in
              SizedBox(
                height: 52,
                child: ElevatedButton(
                  onPressed: onSignIn ?? () {
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>LoginPage()));
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _primaryGreen,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(28),
                    ),
                    textStyle: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  child: const Text('Sign in'),
                ),
              ),

              const SizedBox(height: 12),

              // Secondary CTA: Create an account
              SizedBox(
                height: 52,
                child: OutlinedButton(
                  onPressed: onCreateAccount ?? () {
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>RegisterPage()));
                  },
                  style: OutlinedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: _textDark,
                    side: const BorderSide(color: _borderLight),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(28),
                    ),
                    textStyle: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  child: const Text('Create an account'),
                ),
              ),

              const SizedBox(height: 14),

              // Legal footer
              RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  style: const TextStyle(
                    fontSize: 11.5,
                    height: 1.4,
                    color: _textMuted,
                  ),
                  children: [
                    const TextSpan(text: "By continuing, you agree to Looma's "),
                    TextSpan(
                      text: 'Terms of Service',
                      style: const TextStyle(
                        decoration: TextDecoration.underline,
                        fontWeight: FontWeight.w500,
                      ),
                      recognizer: TapGestureRecognizer()..onTap = onTermsTap,
                    ),
                    const TextSpan(text: ' and\n'),
                    TextSpan(
                      text: 'Privacy Policy.',
                      style: const TextStyle(
                        decoration: TextDecoration.underline,
                        fontWeight: FontWeight.w500,
                      ),
                      recognizer: TapGestureRecognizer()..onTap = onPrivacyTap,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}