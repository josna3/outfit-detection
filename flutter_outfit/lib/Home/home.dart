
import 'package:flutter/material.dart';
import 'package:flutter_outfit/navigation/main_navigation.dart';

class OutfitHomeScreen extends StatefulWidget {
  const OutfitHomeScreen({
    super.key,
    this.showBottomNav = true,
    this.onTabSelected,
  });

  final bool showBottomNav;
  final ValueChanged<int>? onTabSelected;

  @override
  State<OutfitHomeScreen> createState() => _OutfitHomeScreenState();
}

class _OutfitHomeScreenState extends State<OutfitHomeScreen> {

  // Colors
  static const Color _forestGreen = Color(0xFF1B3B2B);
  static const Color _peachBadge = Color(0xFFF9DCD2);
  static const Color _peachText = Color(0xFF8C4A32);
  static const Color _cardBorder = Color(0xFFE6E6E6);
  static const Color _textDark = Color(0xFF1A1A1A);
  static const Color _textMuted = Color(0xFF666666);
  static const Color _background = Color(0xFFFBFBFB);

  // Variables
  int _selectedIndex = 0;
  bool _isSaved = false;

  void _navigateToTab(int index) {
    if (widget.onTabSelected != null) {
      widget.onTabSelected!(index);
      return;
    }
    if (index == _selectedIndex) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => MainNavigationScreen(initialIndex: index),
      ),
    );
  }

  // SnackBar
  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  // Header section
  Widget _buildHeader() {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Row(
                children: [
                  Icon(
                    Icons.wb_sunny_outlined,
                    size: 16,
                    color: Color(0xFFD98A2B),
                  ),
                  SizedBox(width: 5),
                  Text(
                    '18°C · Mild & Sunny',
                    style: TextStyle(
                      fontSize: 12,
                      color: _textMuted,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 5),
              const Text(
                'Good morning, Maya',
                style: TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                  color: _textDark,
                ),
              ),
            ],
          ),
        ),

        GestureDetector(
          onTap: () {
            _navigateToTab(3);
          },
          child: const CircleAvatar(
            radius: 23,
            backgroundColor: Color(0xFFE5E2DC),
            child: Icon(
              Icons.person,
              color: _textDark,
              size: 25,
            ),
          ),
        ),
      ],
    );
  }

  // Scan outfit banner
  Widget _buildScanBanner() {
    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: () {
        _navigateToTab(1);
      },
      child: Container(
        padding: const EdgeInsets.all(17),
        decoration: BoxDecoration(
          color: _forestGreen,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Scan today's outfit",
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 5),
                  Text(
                    'Detect garments and get instant styling pairings.',
                    style: TextStyle(
                      fontSize: 12,
                      color: Color(0xFFD8E2DC),
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(width: 12),

            Container(
              height: 45,
              width: 45,
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.camera_alt_outlined,
                color: _forestGreen,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Section heading
  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 17,
        fontWeight: FontWeight.bold,
        color: _textDark,
      ),
    );
  }

  // Outfit image placeholder
  Widget _buildImagePlaceholder({
    required String title,
    required IconData icon,
    required double height,
  }) {
    return Container(
      height: height,
      width: double.infinity,
      color: const Color(0xFFECEAE4),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            size: 30,
            color: _textMuted,
          ),
          const SizedBox(height: 7),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 12,
                color: _textMuted,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Outfit tags
  Widget _buildOutfitTag(String title) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 11,
        vertical: 7,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFFF6F6F6),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: _cardBorder),
      ),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 11,
          color: _textDark,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  // Main AI outfit card
  Widget _buildOutfitCard() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: _cardBorder),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          _buildImagePlaceholder(
            title: 'Sage blazer, white tee, cream trousers, tan loafers & watch',
            icon: Icons.checkroom_outlined,
            height: 190,
          ),

          Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Row(
                  children: [
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Sage Linen Studio',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: _textDark,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            '3 items from your closet · Studio casual',
                            style: TextStyle(
                              fontSize: 11.5,
                              color: _textMuted,
                            ),
                          ),
                        ],
                      ),
                    ),

                    InkWell(
                      onTap: () {
                        setState(() {
                          _isSaved = !_isSaved;
                        });

                        _showMessage(
                          _isSaved
                              ? 'Outfit saved successfully'
                              : 'Outfit removed from saved',
                        );
                      },
                      child: Container(
                        height: 38,
                        width: 38,
                        decoration: BoxDecoration(
                          color: _isSaved ? _forestGreen : Colors.white,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: _cardBorder),
                        ),
                        child: Icon(
                          _isSaved
                              ? Icons.bookmark
                              : Icons.bookmark_border,
                          color: _isSaved ? Colors.white : _textDark,
                          size: 20,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 13),

                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _buildOutfitTag('Sage Blazer'),
                    _buildOutfitTag('Cream Trouser'),
                    _buildOutfitTag('Tan Loafer'),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // AI match badge
  Widget _buildMatchBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 5,
      ),
      decoration: BoxDecoration(
        color: _peachBadge,
        borderRadius: BorderRadius.circular(15),
      ),
      child: const Text(
        '96% Match',
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: _peachText,
        ),
      ),
    );
  }

  // Pair card
  Widget _buildPairCard({
    required String title,
    required String subtitle,
    required String imageTitle,
    required IconData icon,
  }) {
    return Expanded(
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () {
          _showMessage('Opened $title');
        },
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: _cardBorder),
          ),
          clipBehavior: Clip.antiAlias,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              _buildImagePlaceholder(
                title: imageTitle,
                icon: icon,
                height: 125,
              ),

              Padding(
                padding: const EdgeInsets.all(11),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: _textDark,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 11,
                        color: _textMuted,
                      ),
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

  // Wardrobe statistics card
  Widget _buildStatCard({
    required String value,
    required String title,
  }) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(
          vertical: 14,
          horizontal: 5,
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: _cardBorder),
        ),
        child: Column(
          children: [
            Text(
              value,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: _textDark,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              title,
              style: const TextStyle(
                fontSize: 11,
                color: _textMuted,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Bottom navigation
  Widget _buildBottomNavigation() {
    return BottomNavigationBar(
      currentIndex: _selectedIndex,
      onTap: (index) {
        setState(() {
          _selectedIndex = index;
        });
        _navigateToTab(index);
      },
      type: BottomNavigationBarType.fixed,
      backgroundColor: Colors.white,
      selectedItemColor: _forestGreen,
      unselectedItemColor: _textMuted,
      selectedFontSize: 11,
      unselectedFontSize: 11,
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.home_outlined),
          activeIcon: Icon(Icons.home),
          label: 'Home',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.camera_alt_outlined),
          activeIcon: Icon(Icons.camera_alt),
          label: 'Scan',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.checkroom_outlined),
          activeIcon: Icon(Icons.checkroom),
          label: 'Closet',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person_outline),
          activeIcon: Icon(Icons.person),
          label: 'Profile',
        ),
      ],
    );
  }

  // Main screen
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _background,

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(18, 15, 18, 25),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // Header
              _buildHeader(),

              const SizedBox(height: 20),

              // Scan banner
              _buildScanBanner(),

              const SizedBox(height: 23),

              // Today's AI outfit
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildSectionTitle("Today's AI outfit pick"),
                  _buildMatchBadge(),
                ],
              ),

              const SizedBox(height: 12),

              _buildOutfitCard(),

              const SizedBox(height: 23),

              // Pairs with closet
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildSectionTitle('Pairs with your closet'),
                  GestureDetector(
                    onTap: () {
                      _showMessage('See all pairings');
                    },
                    child: const Text(
                      'See all',
                      style: TextStyle(
                        fontSize: 12,
                        color: _textMuted,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              Row(
                children: [
                  _buildPairCard(
                    title: 'Terracotta Knit Polo',
                    subtitle: 'Matches 8 bottoms',
                    imageTitle: 'Terracotta knit polo',
                    icon: Icons.checkroom_outlined,
                  ),

                  const SizedBox(width: 12),

                  _buildPairCard(
                    title: 'Olive Trench Coat',
                    subtitle: 'Matches 11 looks',
                    imageTitle: 'Olive trench coat',
                    icon: Icons.dry_cleaning_outlined,
                  ),
                ],
              ),

              const SizedBox(height: 23),

              // Wardrobe snapshot
              _buildSectionTitle('Wardrobe snapshot'),

              const SizedBox(height: 12),

              Row(
                children: [
                  _buildStatCard(
                    value: '42',
                    title: 'Items',
                  ),

                  const SizedBox(width: 10),

                  _buildStatCard(
                    value: '18',
                    title: 'Outfits',
                  ),

                  const SizedBox(width: 10),

                  _buildStatCard(
                    value: '84%',
                    title: 'Worn',
                  ),
                ],
              ),
            ],
          ),
        ),
      ),

      bottomNavigationBar:
          widget.showBottomNav ? _buildBottomNavigation() : null,
    );
  }
}
