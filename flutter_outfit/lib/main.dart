import 'package:flutter/material.dart';
import 'package:flutter_outfit/Looma%20App/splash.dart';
import 'package:flutter_outfit/Welcome screen/welcome.dart' hide WelcomeScreen;
import 'package:flutter_outfit/login/login.dart';
import 'package:flutter_outfit/navigation/main_navigation.dart';
import 'package:flutter_outfit/onboard%20screen/onboardscreen.dart';

void main() {
  runApp(const Myapp());
}

class Myapp extends StatelessWidget {
  const Myapp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home:LoomaSplashScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
