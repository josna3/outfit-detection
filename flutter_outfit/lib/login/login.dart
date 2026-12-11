
import 'package:flutter/material.dart';
import 'package:flutter_outfit/Register/register.dart';
import 'package:flutter_outfit/forget_password/forget_password.dart';
import 'package:flutter_outfit/navigation/main_navigation.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool obscurePassword = true;

  final Color darkGreen = const Color(0xFF104B37);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFFFCFDFC),
              Color(0xFFF7FAF8),
              Color(0xFFE5ECFA),
              Color(0xFFECE5F8),
            ],
          ),
        ),
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: constraints.maxHeight,
                  ),
                  child: IntrinsicHeight(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 19,
                      ),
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
                                    shape: BoxShape.circle,
                                    color: Colors.white,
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

                          // Welcome Text
                          const Text(
                            'Welcome back',
                            style: TextStyle(
                              fontFamily: 'Georgia',
                              fontSize: 25,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF111111),
                            ),
                          ),

                          const SizedBox(height: 3),

                          const Text(
                            "Sign in to open your wardrobe and today's\noutfit picks.",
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

                          // Email Field
                          TextField(
                            controller: emailController,
                            keyboardType: TextInputType.emailAddress,
                            style: const TextStyle(fontSize: 12),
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
                              contentPadding:
                                  const EdgeInsets.symmetric(vertical: 13),
                              filled: true,
                              fillColor: Colors.white.withOpacity(0.65),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(11),
                                borderSide: const BorderSide(
                                  color: Color(0xFFD5DDD8),
                                ),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(11),
                                borderSide: const BorderSide(
                                  color: Color(0xFFD5DDD8),
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(11),
                                borderSide: BorderSide(
                                  color: darkGreen,
                                ),
                              ),
                            ),
                          ),

                          const SizedBox(height: 13),

                          // Password Label
                          const Text(
                            'Password',
                            style: TextStyle(
                              fontSize: 11,
                              color: Colors.black,
                            ),
                          ),

                          const SizedBox(height: 5),

                          // Password Field
                          TextField(
                            controller: passwordController,
                            obscureText: obscurePassword,
                            style: const TextStyle(fontSize: 12),
                            decoration: InputDecoration(
                              hintText: 'Enter your password',
                              hintStyle: const TextStyle(
                                fontSize: 11,
                                color: Color(0xFF78817D),
                              ),
                              prefixIcon: const Icon(
                                Icons.lock_outline,
                                size: 17,
                                color: Color(0xFF183D32),
                              ),
                              suffixIcon: IconButton(
                                icon: Icon(
                                  obscurePassword
                                      ? Icons.visibility_outlined
                                      : Icons.visibility_off_outlined,
                                  size: 17,
                                  color: const Color(0xFF183D32),
                                ),
                                onPressed: () {
                                  setState(() {
                                    obscurePassword = !obscurePassword;
                                  });
                                },
                              ),
                              contentPadding:
                                  const EdgeInsets.symmetric(vertical: 13),
                              filled: true,
                              fillColor: Colors.white.withOpacity(0.65),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(11),
                                borderSide: const BorderSide(
                                  color: Color(0xFFD5DDD8),
                                ),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(11),
                                borderSide: const BorderSide(
                                  color: Color(0xFFD5DDD8),
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(11),
                                borderSide: BorderSide(
                                  color: darkGreen,
                                ),
                              ),
                            ),
                          ),

                          // Forgot Password
                          Align(
                            alignment: Alignment.centerRight,
                            child: TextButton(
                              onPressed: () {
                               Navigator.push(context, MaterialPageRoute(builder: (context)=>ForgotPasswordPage())); 
                              },
                              style: TextButton.styleFrom(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 3,
                                ),
                                minimumSize: Size.zero,
                                tapTargetSize:
                                    MaterialTapTargetSize.shrinkWrap,
                              ),
                              child: const Text(
                                'Forgot password?',
                                style: TextStyle(
                                  fontSize: 10,
                                  color: Color(0xFF174B37),
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ),

                          const SizedBox(height: 9),

                          // Sign In Button
                          SizedBox(
                            width: double.infinity,
                            height: 39,
                            child: ElevatedButton(
                              onPressed: () {
                                Navigator.pushAndRemoveUntil(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        const MainNavigationScreen(),
                                  ),
                                  (route) => false,
                                );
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
                                'Sign in',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),

                          const SizedBox(height: 20),

                          // OR Divider
                          Row(
                            children: [
                              const Expanded(
                                child: Divider(
                                  color: Color(0xFFBEC9C2),
                                  thickness: 1,
                                ),
                              ),
                              const Padding(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 8,
                                ),
                                child: Text(
                                  'or continue with',
                                  style: TextStyle(
                                    fontSize: 10,
                                    color: Color(0xFF333D37),
                                  ),
                                ),
                              ),
                              const Expanded(
                                child: Divider(
                                  color: Color(0xFFBEC9C2),
                                  thickness: 1,
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 17),

                          // Google and Apple Buttons
                          Row(
                            children: [
                              Expanded(
                                child: SizedBox(
                                  height: 40,
                                  child: OutlinedButton(
                                    onPressed: () {
                                      // Google Sign In
                                    },
                                    style: OutlinedButton.styleFrom(
                                      backgroundColor:
                                          Colors.white.withOpacity(0.8),
                                      side: const BorderSide(
                                        color: Color(0xFFD5DDD8),
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(25),
                                      ),
                                    ),
                                    child: const Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          'G',
                                          style: TextStyle(
                                            fontSize: 11,
                                            fontWeight: FontWeight.bold,
                                            color: Color(0xFF4285F4),
                                          ),
                                        ),
                                        SizedBox(width: 7),
                                        Text(
                                          'Google',
                                          style: TextStyle(
                                            fontSize: 11,
                                            color: Colors.black,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),

                              const SizedBox(width: 7),

                              Expanded(
                                child: SizedBox(
                                  height: 40,
                                  child: OutlinedButton(
                                    onPressed: () {
                                      // Apple Sign In
                                    },
                                    style: OutlinedButton.styleFrom(
                                      backgroundColor:
                                          Colors.white.withOpacity(0.8),
                                      side: const BorderSide(
                                        color: Color(0xFFD5DDD8),
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(25),
                                      ),
                                    ),
                                    child: const Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Icon(
                                          Icons.phone_iphone,
                                          size: 14,
                                          color: Colors.black,
                                        ),
                                        SizedBox(width: 6),
                                        Text(
                                          'Apple',
                                          style: TextStyle(
                                            fontSize: 11,
                                            color: Colors.black,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),

                          const Spacer(),

                          // Create Account
                          Center(
                            child: Padding(
                              padding: const EdgeInsets.only(
                                bottom: 17,
                                top: 35,
                              ),
                              child: GestureDetector(
                                onTap: () {
                               Navigator.push(context, MaterialPageRoute(builder: (context)=>RegisterPage()));
                                },
                                child: RichText(
                                  text: const TextSpan(
                                    style: TextStyle(
                                      fontSize: 10,
                                      color: Color(0xFF333D37),
                                    ),
                                    children: [
                                      TextSpan(
                                        text: 'New to Looma? ',
                                      ),
                                      TextSpan(
                                        text: 'Create an account',
                                        style: TextStyle(
                                          color: Color(0xFF174B37),
                                          fontWeight: FontWeight.w500,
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
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
