
import 'package:flutter/material.dart';
import 'package:flutter_outfit/navigation/main_navigation.dart';

class OutfitScannerScreen extends StatefulWidget {
  const OutfitScannerScreen({
    super.key,
    this.showBottomNav = true,
    this.onTabSelected,
  });

  final bool showBottomNav;
  final ValueChanged<int>? onTabSelected;

  @override
  State<OutfitScannerScreen> createState() =>
      _OutfitScannerScreenState();
}

class _OutfitScannerScreenState extends State<OutfitScannerScreen> {

  // Colors
  static const Color _forestGreen = Color(0xFF1B3B2B);
  static const Color _peachBadge = Color(0xFFF9DCD2);
  static const Color _peachText = Color(0xFF8C4A32);
  static const Color _cardBorder = Color(0xFFE5E5E5);
  static const Color _textDark = Color(0xFF1A1A1A);
  static const Color _textMuted = Color(0xFF666666);
  static const Color _background = Color(0xFFFBFBFB);

  // Variables
  int _selectedMode = 0;
  int _selectedIndex = 1;
  bool _flashOn = false;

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

  final List<String> _detectedPieces = [
    'Olive Trench Coat',
    'Cream Ribbed Knit',
    'Stone Trouser',
  ];

  // Show message
  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  // App bar title
  Widget _buildHeader() {
    return Row(
      children: [
        const Expanded(
          child: Text(
            'Outfit Scanner',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: _textDark,
            ),
          ),
        ),

        _buildHeaderButton(
          icon: _flashOn
              ? Icons.flash_on_outlined
              : Icons.flash_off_outlined,
          onTap: () {
            setState(() {
              _flashOn = !_flashOn;
            });

            _showMessage(
              _flashOn ? 'Flash on' : 'Flash off',
            );
          },
        ),

        const SizedBox(width: 9),

        _buildHeaderButton(
          icon: Icons.photo_library_outlined,
          onTap: () {
            _showMessage('Opening photo gallery');
          },
        ),
      ],
    );
  }

  // Header icon button
  Widget _buildHeaderButton({
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(30),
      child: Container(
        height: 38,
        width: 38,
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          border: Border.all(color: _cardBorder),
        ),
        child: Icon(
          icon,
          size: 19,
          color: _textDark,
        ),
      ),
    );
  }

  // Scanner mode switcher
  Widget _buildModeSwitcher() {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: const Color(0xFFF2F2F2),
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: _cardBorder),
      ),
      child: Row(
        children: [
          _buildModeButton(
            title: 'Full Outfit',
            index: 0,
          ),

          _buildModeButton(
            title: 'Single Item',
            index: 1,
          ),
        ],
      ),
    );
  }

  // Individual mode button
  Widget _buildModeButton({
    required String title,
    required int index,
  }) {
    bool isSelected = _selectedMode == index;

    return Expanded(
      child: InkWell(
        borderRadius: BorderRadius.circular(22),
        onTap: () {
          setState(() {
            _selectedMode = index;
          });
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: isSelected ? _forestGreen : Colors.transparent,
            borderRadius: BorderRadius.circular(22),
          ),
          alignment: Alignment.center,
          child: Text(
            title,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: isSelected ? Colors.white : _textMuted,
            ),
          ),
        ),
      ),
    );
  }

  // Floating information label
  Widget _buildFloatingLabel({
    required String title,
    Color? dotColor,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 11,
        vertical: 7,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (dotColor != null) ...[
            Container(
              height: 7,
              width: 7,
              decoration: BoxDecoration(
                color: dotColor,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 6),
          ],

          Text(
            title,
            style: const TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w600,
              color: _textDark,
            ),
          ),
        ],
      ),
    );
  }

  // Camera control button
  Widget _buildCameraButton({
    required IconData icon,
    required VoidCallback onTap,
    double size = 45,
    Color color = Colors.white,
    Color iconColor = _textDark,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(50),
      child: Container(
        height: size,
        width: size,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.12),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Icon(
          icon,
          color: iconColor,
          size: 21,
        ),
      ),
    );
  }

  // Scanner viewfinder
  Widget _buildViewfinder() {
    return Container(
      height: 355,
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFFE7E2D8),
        borderRadius: BorderRadius.circular(22),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [

          // Camera preview placeholder
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0xFFEDE8DF),
                  Color(0xFFD9D1C5),
                ],
              ),
            ),
            child: const Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.person_outline,
                  size: 90,
                  color: Color(0xFF7B746A),
                ),
                SizedBox(height: 8),
                Text(
                  'Mirror outfit viewfinder preview',
                  style: TextStyle(
                    fontSize: 12,
                    color: Color(0xFF6A635A),
                  ),
                ),
              ],
            ),
          ),

          // Detection labels
          Positioned(
            top: 14,
            left: 12,
            child: _buildFloatingLabel(
              title: '3 garments detected',
              dotColor: Colors.green,
            ),
          ),

          Positioned(
            top: 112,
            right: 12,
            child: _buildFloatingLabel(
              title: 'Olive Trench 98%',
            ),
          ),

          Positioned(
            bottom: 100,
            left: 12,
            child: _buildFloatingLabel(
              title: 'Cream Knit 95%',
            ),
          ),

          // Camera buttons
          Positioned(
            bottom: 17,
            left: 18,
            right: 18,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [

                _buildCameraButton(
                  icon: Icons.history,
                  onTap: () {
                    _showMessage('Opened scan history');
                  },
                ),

                _buildCameraButton(
                  icon: Icons.crop_free,
                  size: 58,
                  color: _forestGreen,
                  iconColor: Colors.white,
                  onTap: () {
                    _showMessage('Scanning garments...');
                  },
                ),

                _buildCameraButton(
                  icon: Icons.photo_camera_outlined,
                  onTap: () {
                    _showMessage('Captured outfit photo');
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Section heading
  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.bold,
        color: _textDark,
      ),
    );
  }

  // Detected clothing tag
  Widget _buildClothingTag(String title) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 8,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F8F8),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: _cardBorder),
      ),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: _textDark,
        ),
      ),
    );
  }

  // Detected pieces card
  Widget _buildDetectedPiecesCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: _cardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          // Card heading
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildSectionTitle('Detected pieces'),
                    const SizedBox(height: 4),
                    const Text(
                      'Ready to save or style now.',
                      style: TextStyle(
                        fontSize: 12,
                        color: _textMuted,
                      ),
                    ),
                  ],
                ),
              ),

              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: _peachBadge,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: const Text(
                  'Earth Tones',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: _peachText,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          // Detected garments
          Wrap(
            spacing: 8,
            runSpacing: 9,
            children: _detectedPieces.map((piece) {
              return _buildClothingTag(piece);
            }).toList(),
          ),

          const SizedBox(height: 18),

          // Get outfit pairings button
          SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton.icon(
              onPressed: () {
                _showMessage('Generating outfit pairings...');
              },
              icon: const Icon(
                Icons.auto_awesome,
                size: 18,
              ),
              label: const Text(
                'Get outfit pairings',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: _forestGreen,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(25),
                ),
              ),
            ),
          ),
        ],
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
          padding: const EdgeInsets.fromLTRB(18, 12, 18, 22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // Header
              _buildHeader(),

              const SizedBox(height: 20),

              // Mode switcher
              _buildModeSwitcher(),

              const SizedBox(height: 15),

              // Scanner preview
              _buildViewfinder(),

              const SizedBox(height: 16),

              // Detected pieces
              _buildDetectedPiecesCard(),
            ],
          ),
        ),
      ),

      bottomNavigationBar:
          widget.showBottomNav ? _buildBottomNavigation() : null,
    );
  }
}
