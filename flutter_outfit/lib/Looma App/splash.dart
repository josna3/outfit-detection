import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_outfit/Welcome%20screen/welcome.dart';

class LoomaSplashScreen extends StatefulWidget {
  const LoomaSplashScreen({
    super.key,
    this.onFinished,
    this.duration = const Duration(seconds: 3),
  });

  final VoidCallback? onFinished;
  final Duration duration;

  @override
  State<LoomaSplashScreen> createState() => _LoomaSplashScreenState();
}

class _LoomaSplashScreenState extends State<LoomaSplashScreen>
    with SingleTickerProviderStateMixin {
  static const Color _bgGreen = Color(0xFF173F28);
  static const Color _badgeGreen = Color(0xFF2B513B);
  static const Color _badgeBorder = Color(0xFF3E634D);
  static const Color _textWhite = Color(0xFFF6F7F4);
  static const Color _textMuted = Color(0xFF9EB0A4);
  static const Color _trackBg = Color(0xFF2B4F39);

  late final AnimationController _progressController;
  Timer? _navTimer;

  @override
  void initState() {
    super.initState();
    _progressController = AnimationController(
      vsync: this,
      duration: widget.duration,
    )..forward();

    _navTimer = Timer(widget.duration, () {
      if (mounted) {
        widget.onFinished?.call();
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>LoomaOnboardingScreen(heroImageUrl: 'https://m.media-amazon.com/images/I/81v43D8HBTL._AC_UY1100_.jpg')));
      }
    });
  }

  @override
  void dispose() {
    _navTimer?.cancel();
    _progressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgGreen,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Top-right label
              const Align(
                alignment: Alignment.centerRight,
                child: Text(
                  'AI Wardrobe Stylist',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    color: _textMuted,
                    letterSpacing: 0.1,
                  ),
                ),
              ),

              const Spacer(),

              // Center hanger badge + Looma + tagline
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 64,
                    height: 64,
                    decoration: BoxDecoration(
                      color: _badgeGreen,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: _badgeBorder, width: 1),
                    ),
                    alignment: Alignment.center,
                    child: const Icon(
                      Icons.checkroom_outlined,
                      size: 28,
                      color: _textWhite,
                    ),
                  ),
                  const SizedBox(height: 18),
                  const Text(
                    'Looma',
                    style: TextStyle(
                      fontFamily: 'Georgia',
                      fontSize: 32,
                      fontWeight: FontWeight.w700,
                      color: _textWhite,
                      letterSpacing: -0.4,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Snap your look. Get styled in seconds.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w400,
                      color: _textMuted,
                    ),
                  ),
                ],
              ),

              const Spacer(),

              // Bottom progress bar + loading text
              Center(
                child: SizedBox(
                  width: 150,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      AnimatedBuilder(
                        animation: _progressController,
                        builder: (context, _) {
                          return ClipRRect(
                            borderRadius: BorderRadius.circular(2),
                            child: LinearProgressIndicator(
                              value: _progressController.value,
                              minHeight: 2.5,
                              backgroundColor: _trackBg,
                              valueColor: const AlwaysStoppedAnimation<Color>(
                                _textWhite,
                              ),
                            ),
                          );
                        },
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        'Preparing your closet',
                        style: TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w400,
                          color: _textMuted,
                        ),
                      ),
                    ],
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