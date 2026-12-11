
import 'package:flutter/material.dart';
import 'package:flutter_outfit/Edit%20profile/edit_profile.dart';
import 'package:flutter_outfit/login/login.dart';
import 'package:flutter_outfit/navigation/main_navigation.dart';
import 'package:flutter_outfit/reset_password/new_password.dart';


class ProfilePage extends StatefulWidget {
  const ProfilePage({
    super.key,
    this.showBottomNav = true,
    this.onTabSelected,
  });

  final bool showBottomNav;
  final ValueChanged<int>? onTabSelected;

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  bool outfitAlerts = true;
  int selectedIndex = 3;

  final Color green = const Color(0xFF174832);
  final Color background = const Color(0xFFF7F9F7);

  void _navigateToTab(int index) {
    if (widget.onTabSelected != null) {
      widget.onTabSelected!(index);
      return;
    }
    if (index == selectedIndex) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => MainNavigationScreen(initialIndex: index),
      ),
    );
  }

  Widget statCard(String number, String label) {
    return Expanded(
      child: Container(
        height: 54,
        margin: const EdgeInsets.only(right: 5),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: const Color(0xFFD9DFDA)),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              number,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              label,
              style: const TextStyle(fontSize: 9),
            ),
          ],
        ),
      ),
    );
  }

  Widget settingTile(
    IconData icon,
    String title, {
    String? subtitle,
    Widget? trailing,
    VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: subtitle == null ? 36 : 48,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: const BoxDecoration(
          border: Border(
            bottom: BorderSide(color: Color(0xFFE5E9E5)),
          ),
        ),
        child: Row(
          children: [
            Icon(icon, size: 14, color: green),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(fontSize: 10),
                  ),
                  if (subtitle != null)
                    Text(
                      subtitle,
                      style: const TextStyle(
                        fontSize: 8,
                        color: Colors.black54,
                      ),
                    ),
                ],
              ),
            ),
            trailing ??
                const Icon(
                  Icons.chevron_right,
                  size: 17,
                  color: Color(0xFF174832),
                ),
          ],
        ),
      ),
    );
  }

  Widget sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(
        title,
        style: const TextStyle(fontSize: 10),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        child: Container(
          margin: const EdgeInsets.fromLTRB(4, 4, 4, 0),
          decoration: BoxDecoration(
            border: Border.all(
              color: const Color(0xFF625BFF),
              width: 1.5,
            ),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(18, 15, 18, 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Profile heading
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Profile',
                            style: TextStyle(
                              fontFamily: 'Georgia',
                              fontWeight: FontWeight.bold,
                              fontSize: 17,
                            ),
                          ),
                          OutlinedButton.icon(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      const EditProfileScreen(),
                                ),
                              );
                            },
                            icon: const Icon(
                              Icons.edit_outlined,
                              size: 12,
                            ),
                            label: const Text(
                              'Edit',
                              style: TextStyle(fontSize: 9),
                            ),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: green,
                              minimumSize: const Size(55, 27),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                              ),
                              side: const BorderSide(
                                color: Color(0xFFD9DFDA),
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 10),

                      // Profile picture
                      Center(
                        child: Container(
                          height: 64,
                          width: 64,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: const Color(0xFFF5F7F5),
                            border: Border.all(
                              color: const Color(0xFFD9DFDA),
                            ),
                          ),
                          child: const Center(
                            child: Text(
                              'Maya Lin\nprofile\nportrait',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 10,
                                color: Colors.black54,
                              ),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 7),

                      const Center(
                        child: Text(
                          'Maya Lin',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                      ),

                      const SizedBox(height: 2),

                      const Center(
                        child: Text(
                          '@mayalin · Everyday Minimalist',
                          style: TextStyle(fontSize: 9),
                        ),
                      ),

                      const SizedBox(height: 4),

                      const Center(
                        child: Text(
                          'Curating effortless sage, linen, and earth-\ntone looks.',
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 9),
                        ),
                      ),

                      const SizedBox(height: 16),

                      // Statistics
                      Row(
                        children: [
                          statCard('42', 'Items'),
                          statCard('18', 'Outfits'),
                          statCard('6', 'Saved'),
                        ],
                      ),

                      const SizedBox(height: 17),

                      // Account section
                      sectionTitle('Account'),

                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: const Color(0xFFD9DFDA),
                          ),
                        ),
                        child: Column(
                          children: [
                            settingTile(
                              Icons.person_outline,
                              'Edit profile',
                              onTap: () {
                                Navigator.push( context,MaterialPageRoute(builder: (context) =>EditProfileScreen()));
                              },
                            ),
                            settingTile(
                              Icons.lock_outline,
                              'Change password',
                              onTap: () {
                                Navigator.push(context, MaterialPageRoute(builder: (context)=>NewPasswordPage()));
                              },
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 17),

                      // Preferences
                      sectionTitle('Preferences'),

                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: const Color(0xFFD9DFDA),
                          ),
                        ),
                        child: Column(
                          children: [
                            settingTile(
                              Icons.accessibility_new,
                              'Style profile',
                              subtitle: 'Minimal · Earth Tones',
                              onTap: () {},
                            ),
                            settingTile(
                              Icons.notifications_none,
                              'Daily outfit alerts',
                              trailing: GestureDetector(
                                onTap: () {
                                  setState(() {
                                    outfitAlerts = !outfitAlerts;
                                  });
                                },
                                child: Icon(
                                  outfitAlerts
                                      ? Icons.check_box
                                      : Icons.check_box_outline_blank,
                                  color: outfitAlerts
                                      ? green
                                      : Colors.grey,
                                  size: 14,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 17),

                      // Logout
                      SizedBox(
                        width: double.infinity,
                        height: 33,
                        child: ElevatedButton.icon(
                          onPressed: () {
                            showDialog(
                              context: context,
                              builder: (context) => AlertDialog(
                                title: const Text('Log out'),
                                content: const Text(
                                  'Are you sure you want to log out?',
                                ),
                                actions: [
                                  TextButton(
                                    onPressed: () =>
                                        Navigator.pop(context),
                                    child: const Text('Cancel'),
                                  ),
                                  TextButton(
                                    onPressed: () {
                                      Navigator.of(context).pushAndRemoveUntil(
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              const LoginPage(),
                                        ),
                                        (route) => false,
                                      );
                                    },
                                    child: const Text('Log out'),
                                  ),
                                ],
                              ),
                            );
                          },
                          icon: const Icon(
                            Icons.logout,
                            size: 13,
                          ),
                          label: const Text(
                            'Log out',
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFFFDAD7),
                            foregroundColor: Colors.red.shade800,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(25),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Bottom navigation bar
              if (widget.showBottomNav)
                Container(
                  height: 49,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    border: Border(
                      top: BorderSide(color: Color(0xFFD9DFDA)),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      navItem(Icons.home_outlined, 'Home', 0),
                      navItem(Icons.camera_alt_outlined, 'Scan', 1),
                      navItem(Icons.checkroom_outlined, 'Closet', 2),
                      navItem(Icons.person_outline, 'Profile', 3),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget navItem(IconData icon, String label, int index) {
    bool selected = selectedIndex == index;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedIndex = index;
        });
        _navigateToTab(index);
      },
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            size: 16,
            color: selected ? green : Colors.black54,
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: TextStyle(
              fontSize: 8,
              color: selected ? green : Colors.black54,
            ),
          ),
        ],
      ),
    );
  }
}
