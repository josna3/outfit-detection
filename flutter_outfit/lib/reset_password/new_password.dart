
import 'package:flutter/material.dart';
import 'package:flutter_outfit/login/login.dart';
import 'package:flutter_outfit/verification/verification.dart';

class NewPasswordPage extends StatefulWidget {
  const NewPasswordPage({super.key});

  @override
  State<NewPasswordPage> createState() => _NewPasswordPageState();
}

class _NewPasswordPageState extends State<NewPasswordPage> {
  bool hidePassword = true;
  bool hideConfirmPassword = true;

  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  bool get hasEightCharacters =>
      passwordController.text.length >= 8;

  bool get hasUppercaseAndNumber =>
      RegExp(r'[A-Z]').hasMatch(passwordController.text) &&
      RegExp(r'[0-9]').hasMatch(passwordController.text);

  @override
  void dispose() {
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  Widget passwordField({
    required String hint,
    required TextEditingController controller,
    required bool obscureText,
    required VoidCallback toggleVisibility,
  }) {
    return SizedBox(
      height: 40,
      child: TextField(
        controller: controller,
        obscureText: obscureText,
        onChanged: (value) => setState(() {}),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(fontSize: 11),
          prefixIcon: const Icon(
            Icons.lock_outline,
            size: 17,
            color: Colors.black,
          ),
          suffixIcon: IconButton(
            onPressed: toggleVisibility,
            icon: Icon(
              obscureText
                  ? Icons.visibility_outlined
                  : Icons.visibility_off_outlined,
              size: 17,
              color: Colors.black,
            ),
          ),
          contentPadding: const EdgeInsets.symmetric(vertical: 8),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(
              color: Color(0xFFD8DFDA),
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(
              color: Color(0xFF174832),
            ),
          ),
        ),
      ),
    );
  }

  Widget requirement(String text, bool valid) {
    return Row(
      children: [
        Icon(
          Icons.check_circle_outline,
          color: valid ? const Color(0xFF00845B) : Colors.black,
          size: 13,
        ),
        const SizedBox(width: 5),
        Text(
          text,
          style: const TextStyle(fontSize: 10),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F9F7),
      body: SafeArea(
        child: Container(
          margin: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            border: Border.all(
              color: const Color(0xFF625BFF),
              width: 2,
            ),
            borderRadius: BorderRadius.circular(13),
          ),
          child: Column(
            children: [
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 19,
                    vertical: 19,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Header
                      Row(
                        children: [
                          Container(
                            height: 33,
                            width: 33,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.white,
                              border: Border.all(
                                color: const Color(0xFFD8DFDA),
                              ),
                            ),
                            child: IconButton(
                              padding: EdgeInsets.zero,
                              icon: const Icon(
                                Icons.arrow_back,
                                size: 18,
                              ),
                              onPressed: () {
                                Navigator.pop(context);
                              },
                            ),
                          ),
                          const Expanded(
                            child: Center(
                              child: Text(
                                'Looma',
                                style: TextStyle(
                                  fontFamily: 'Georgia',
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 33),
                        ],
                      ),

                      const SizedBox(height: 20),

                      // Heading
                      const Text(
                        'Set a new password',
                        style: TextStyle(
                          fontFamily: 'Georgia',
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 2),

                      const Text(
                        'Choose a strong password you have not used before\non Looma.',
                        style: TextStyle(
                          fontSize: 11,
                          color: Color(0xFF53605A),
                        ),
                      ),

                      const SizedBox(height: 20),

                      // New password
                      const Text(
                        'New password',
                        style: TextStyle(fontSize: 11),
                      ),

                      const SizedBox(height: 4),

                      passwordField(
                        hint: 'Enter new password',
                        controller: passwordController,
                        obscureText: hidePassword,
                        toggleVisibility: () {
                          setState(() {
                            hidePassword = !hidePassword;
                          });
                        },
                      ),

                      const SizedBox(height: 12),

                      // Confirm password
                      const Text(
                        'Confirm password',
                        style: TextStyle(fontSize: 11),
                      ),

                      const SizedBox(height: 4),

                      passwordField(
                        hint: 'Re-enter new password',
                        controller: confirmPasswordController,
                        obscureText: hideConfirmPassword,
                        toggleVisibility: () {
                          setState(() {
                            hideConfirmPassword =
                                !hideConfirmPassword;
                          });
                        },
                      ),

                      const SizedBox(height: 12),

                      // Password requirements
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF0F3F0),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: const Color(0xFFD8DFDA),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            requirement(
                              'At least 8 characters',
                              hasEightCharacters,
                            ),
                            const SizedBox(height: 5),
                            requirement(
                              'One uppercase letter and one number',
                              hasUppercaseAndNumber,
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 13),

                      // Update password button
                      SizedBox(
                        width: double.infinity,
                        height: 39,
                        child: ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF154832),
                            foregroundColor: Colors.white,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(25),
                            ),
                          ),
                          child: GestureDetector(
                            onTap: () {
                              Navigator.push(context, MaterialPageRoute(builder: (context)=>LoginPage()));
                            },
                            child: const Text(
                              'Update password',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Bottom message
              Padding(
                padding: const EdgeInsets.fromLTRB(19, 0, 19, 19),
                child: SizedBox(
                  width: double.infinity,
                  child: const Text(
                    'You will be asked to sign in again after updating.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 10,
                      color: Color(0xFF154832),
                    ),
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
