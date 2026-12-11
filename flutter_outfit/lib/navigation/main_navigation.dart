import 'package:flutter/material.dart';
import 'package:flutter_outfit/Closet%20screen/closet.dart';
import 'package:flutter_outfit/Home/home.dart';
import 'package:flutter_outfit/Outfit%20scan/outfit_scan.dart';
import 'package:flutter_outfit/Profile/profile.dart';

/// Hosts the four primary screens behind a persistent bottom navigation bar.
class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key, this.initialIndex = 0});

  final int initialIndex;

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  static const Color _forestGreen = Color(0xFF1B3B2B);
  static const Color _textMuted = Color(0xFF666666);

  late int _selectedIndex;

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.initialIndex.clamp(0, 3);
  }

  void _selectTab(int index) {
    if (index == _selectedIndex) return;
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: [
          OutfitHomeScreen(
            showBottomNav: false,
            onTabSelected: _selectTab,
          ),
          OutfitScannerScreen(
            showBottomNav: false,
            onTabSelected: _selectTab,
          ),
          ClosetPage(
            showBottomNav: false,
            onTabSelected: _selectTab,
          ),
          ProfilePage(
            showBottomNav: false,
            onTabSelected: _selectTab,
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _selectTab,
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
      ),
    );
  }
}
