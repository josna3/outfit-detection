
import 'package:flutter/material.dart';
import 'package:flutter_outfit/reset_password/new_password.dart';
import 'package:flutter_outfit/verification/verification.dart';

class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({super.key});

  @override
  State<ForgotPasswordPage> createState() =>
      _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  final emailController = TextEditingController();

  final Color darkGreen = const Color(0xFF104B37);

  @override
  void dispose() {
    emailController.dispose();
    super.dispose();
  }

  void sendResetCode() {
    final email = emailController.text.trim();

    if (email.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter your email address'),
        ),
      );
      return;
    }

    if (!RegExp(r'^[^@]+@[^@]+\.[^@]+$').hasMatch(email)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter a valid email address'),
        ),
      );
      return;
    }

    // Connect Firebase password reset functionality here.

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Reset code request submitted'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAF8),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // Back Button and Logo
              SizedBox(
                height: 45,
                child: Row(
                  children: [
                    Container(
                      width: 34,
                      height: 34,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: const Color(0xFFE0E5E1),
                        ),
                      ),
                      child: IconButton(
                        padding: EdgeInsets.zero,
                        icon: const Icon(
                          Icons.arrow_back,
                          size: 17,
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
                            color: Color(0xFF174B37),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(width: 34),
                  ],
                ),
              ),

              const SizedBox(height: 27),

              // Reset Password Icon
              Container(
                height: 39,
                width: 39,
                decoration: BoxDecoration(
                  color: const Color(0xFFFFDCCD),
                  borderRadius: BorderRadius.circular(13),
                ),
                child: const Icon(
                  Icons.lock_reset,
                  size: 22,
                  color: Color(0xFF743A20),
                ),
              ),

              const SizedBox(height: 21),

              // Heading
              const Text(
                'Forgot your password?',
                style: TextStyle(
                  fontFamily: 'Georgia',
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF111111),
                ),
              ),

              const SizedBox(height: 3),

              const Text(
                'Enter the email linked to your Looma account and we\n'
                'will send a 6-digit verification code.',
                style: TextStyle(
                  fontSize: 11,
                  height: 1.5,
                  color: Color(0xFF343E3A),
                ),
              ),

              const SizedBox(height: 20),

              // Email Label
              const Text(
                'Email address',
                style: TextStyle(
                  fontSize: 11,
                  color: Colors.black,
                ),
              ),

              const SizedBox(height: 5),

              // Email Input
              SizedBox(
                height: 40,
                child: TextField(
                  controller: emailController,
                  keyboardType: TextInputType.emailAddress,
                  style: const TextStyle(fontSize: 11),
                  decoration: InputDecoration(
                    hintText: 'maya@looma.style',
                    hintStyle: const TextStyle(
                      fontSize: 11,
                      color: Color(0xFF78817D),
                    ),
                    prefixIcon: const Icon(
                      Icons.mail_outline,
                      size: 17,
                      color: Color(0xFF183D32),
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      vertical: 10,
                    ),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: const BorderSide(
                        color: Color(0xFFD5DDD8),
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: const BorderSide(
                        color: Color(0xFFD5DDD8),
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(
                        color: darkGreen,
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 19),

              // Send Reset Code Button
              SizedBox(
                width: double.infinity,
                height: 40,
                child: ElevatedButton(
                  onPressed:(){
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>VerificationPage()));
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: darkGreen,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                  ),
                  child: const Text(
                    'Send reset code',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 19),

              // Information Box
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFF3F5F2),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: const Color(0xFFD8DFD9),
                  ),
                ),
                child: const Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.info_outline,
                      size: 16,
                      color: Color(0xFF174B37),
                    ),
                    SizedBox(width: 7),
                    Expanded(
                      child: Text(
                        'Codes expire after 10 minutes. Check your '
                        'spam folder if it does not arrive right away.',
                        style: TextStyle(
                          fontSize: 11,
                          height: 1.5,
                          color: Color(0xFF48534D),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const Spacer(),

              // Back to Sign In
              Center(
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 17),
                  child: GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: RichText(
                      text: const TextSpan(
                        style: TextStyle(
                          fontSize: 11,
                          color: Color(0xFF333D37),
                        ),
                        children: [
                          TextSpan(
                            text: 'Remembered it? ',
                          ),
                          TextSpan(
                            text: 'Back to sign in',
                            style: TextStyle(
                              color: Color(0xFF174B37),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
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
