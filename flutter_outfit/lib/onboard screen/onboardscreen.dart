
import 'package:flutter/material.dart';

class OnboardingData {
  final String title;
  final String description;
  final String badge;
  final IconData icon;
  final Color background;
  final Color accent;

  const OnboardingData({
    required this.title,
    required this.description,
    required this.badge,
    required this.icon,
    required this.background,
    required this.accent,
  });
}

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() =>
      _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();

  int _currentPage = 0;

  static const Color green = Color(0xFF173D29);
  static const Color cream = Color(0xFFFAF9F6);

  final List<OnboardingData> pages = const [
    OnboardingData(
      title: 'Discover your style\nwith one simple scan.',
      description:
          'Capture your outfit and let Looma identify '
          'clothing items, colors and styles instantly.',
      badge: 'AI Outfit Detection',
      icon: Icons.document_scanner_outlined,
      background: Color(0xFFE8E5D9),
      accent: Color(0xFF9EAD91),
    ),
    OnboardingData(
      title: 'Your closet,\nendless possibilities.',
      description:
          'Combine the clothes you already own '
          'and discover fresh outfit combinations every day.',
      badge: 'Smart Outfit Ideas',
      icon: Icons.checkroom_outlined,
      background: Color(0xFFE8E1D9),
      accent: Color(0xFFC59B7B),
    ),
    OnboardingData(
      title: 'Dress confidently\nfor every occasion.',
      description:
          'Find personalized fashion recommendations '
          'based on your taste, budget and occasion.',
      badge: 'Personal AI Stylist',
      icon: Icons.auto_awesome_outlined,
      background: Color(0xFFE1E8DF),
      accent: Color(0xFF79947B),
    ),
  ];

  void nextPage() {
    if (_currentPage < pages.length - 1) {
      _controller.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    } else {
      finishOnboarding();
    }
  }

  void finishOnboarding() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => const WelcomeScreen(),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cream,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 23,
            vertical: 12,
          ),
          child: Column(
            children: [

              // TOP BAR
              Row(
                children: [
                  const Icon(
                    Icons.checkroom_outlined,
                    color: green,
                    size: 25,
                  ),
                  const SizedBox(width: 7),
                  const Text(
                    'Looma',
                    style: TextStyle(
                      fontSize: 23,
                      fontWeight: FontWeight.bold,
                      color: green,
                      fontFamily: 'Georgia',
                    ),
                  ),
                  const Spacer(),
                  TextButton(
                    onPressed: finishOnboarding,
                    child: const Text(
                      'Skip',
                      style: TextStyle(
                        color: Colors.black54,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 15),

              // ONBOARDING PAGES
              Expanded(
                child: PageView.builder(
                  controller: _controller,
                  itemCount: pages.length,
                  onPageChanged: (index) {
                    setState(() {
                      _currentPage = index;
                    });
                  },
                  itemBuilder: (context, index) {
                    final page = pages[index];

                    return Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [

                        // IMAGE / ILLUSTRATION AREA
                        Expanded(
                          flex: 6,
                          child: _OnboardingArtwork(
                            page: page,
                            index: index,
                          ),
                        ),

                        const SizedBox(height: 25),

                        // TITLE
                        Text(
                          page.title,
                          style: const TextStyle(
                            fontFamily: 'Georgia',
                            fontSize: 32,
                            height: 1.17,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF18251D),
                          ),
                        ),

                        const SizedBox(height: 13),

                        // DESCRIPTION
                        Text(
                          page.description,
                          style: const TextStyle(
                            fontSize: 14,
                            height: 1.6,
                            color: Color(0xFF68716A),
                          ),
                        ),

                        const Spacer(flex: 1),
                      ],
                    );
                  },
                ),
              ),

              const SizedBox(height: 12),

              // PAGE INDICATORS
              Row(
                children: [
                  Row(
                    children: List.generate(
                      pages.length,
                      (index) {
                        final active = _currentPage == index;

                        return AnimatedContainer(
                          duration:
                              const Duration(milliseconds: 300),
                          margin:
                              const EdgeInsets.only(right: 6),
                          width: active ? 27 : 8,
                          height: 7,
                          decoration: BoxDecoration(
                            color: active
                                ? green
                                : const Color(0xFFD4D8D2),
                            borderRadius:
                                BorderRadius.circular(20),
                          ),
                        );
                      },
                    ),
                  ),
                  const Spacer(),
                  Text(
                    '${_currentPage + 1} / ${pages.length}',
                    style: const TextStyle(
                      color: Colors.black54,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 18),

              // NEXT BUTTON
              SizedBox(
                width: double.infinity,
                height: 54,
                child: ElevatedButton(
                  onPressed: nextPage,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: green,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        _currentPage == pages.length - 1
                            ? 'Get Started'
                            : 'Continue',
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(width: 10),
                      const Icon(
                        Icons.arrow_forward,
                        size: 19,
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }
}

// ARTWORK DESIGN

class _OnboardingArtwork extends StatelessWidget {
  final OnboardingData page;
  final int index;

  const _OnboardingArtwork({
    required this.page,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: page.background,
        borderRadius: BorderRadius.circular(25),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [

          // Decorative circles
          Positioned(
            top: 35,
            right: 35,
            child: Container(
              width: 115,
              height: 115,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: 0.25),
              ),
            ),
          ),

          Positioned(
            bottom: 35,
            left: 25,
            child: Container(
              width: 75,
              height: 75,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: page.accent.withValues(alpha: 0.25),
              ),
            ),
          ),

          // Main illustration
          Container(
            width: 180,
            height: 190,
            decoration: BoxDecoration(
              color: page.accent,
              borderRadius: BorderRadius.circular(30),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.08),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Icon(
              page.icon,
              color: Colors.white,
              size: 95,
            ),
          ),

          // Small floating icon
          Positioned(
            top: 45,
            left: 25,
            child: _floatingIcon(
              Icons.favorite_outline,
            ),
          ),

          Positioned(
            top: 75,
            right: 25,
            child: _floatingIcon(
              Icons.auto_awesome,
            ),
          ),

          Positioned(
            bottom: 105,
            right: 20,
            child: _floatingIcon(
              Icons.check_circle_outline,
            ),
          ),

          // Bottom information badge
          Positioned(
            left: 18,
            right: 18,
            bottom: 18,
            child: Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  Container(
                    height: 39,
                    width: 39,
                    decoration: BoxDecoration(
                      color: page.background,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      Icons.auto_awesome,
                      color: const Color(0xFF244936),
                      size: 21,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      page.badge,
                      style: const TextStyle(
                        color: Color(0xFF203B2B),
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const Icon(
                    Icons.verified,
                    color: Color(0xFF537D60),
                    size: 20,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _floatingIcon(IconData icon) {
    return Container(
      height: 43,
      width: 43,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Icon(
        icon,
        color: const Color(0xFF244936),
        size: 21,
      ),
    );
  }
}

// TEMPORARY WELCOME SCREEN

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAF9F6),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(25),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.checkroom_rounded,
                size: 75,
                color: Color(0xFF173D29),
              ),
              const SizedBox(height: 20),
              const Text(
                'Welcome to Looma',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Georgia',
                  color: Color(0xFF173D29),
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Your personal AI fashion stylist.',
                style: TextStyle(
                  fontSize: 15,
                  color: Colors.black54,
                ),
              ),
              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF173D29),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 40,
                    vertical: 15,
                  ),
                ),
                child: const Text('Explore Looma'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
