import 'dart:ui';
import 'package:flutter/material.dart';

import '../database/database_helper.dart';
import '../models/user.dart';
import 'main_navigation.dart';
import 'register_screen.dart';

class LoginScreen extends StatefulWidget {

  // ✅ STORE CURRENT LOGGED IN USER
  static User? currentUser;

  final VoidCallback toggleTheme;
  final bool isDarkMode;

  const LoginScreen({
    super.key,
    required this.toggleTheme,
    required this.isDarkMode,
  });

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  final _formKey = GlobalKey<FormState>();

  final TextEditingController emailController =
      TextEditingController();

  final TextEditingController passwordController =
      TextEditingController();

  bool isLoading = false;

  // ✅ GLASSMORPHISM CONTAINER
  Widget glassContainer({required Widget child}) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(25),

      child: BackdropFilter(
        filter: ImageFilter.blur(
          sigmaX: 15,
          sigmaY: 15,
        ),

        child: Container(
          padding: const EdgeInsets.all(25),

          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.15),

            borderRadius: BorderRadius.circular(25),

            border: Border.all(
              color: Colors.white.withOpacity(0.3),
            ),
          ),

          child: child,
        ),
      ),
    );
  }

  // ✅ LOGIN FUNCTION
  Future<void> loginUser() async {

    // VALIDATION
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      isLoading = true;
    });

    try {

      // CHECK USER FROM SQLITE
      final User? user =
          await DatabaseHelper.instance.loginUser(
        emailController.text.trim(),
        passwordController.text.trim(),
      );

      if (!mounted) return;

      // LOGIN SUCCESS
      if (user != null) {

        // SAVE CURRENT USER
        LoginScreen.currentUser = user;

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Welcome ${user.name}"),
          ),
        );

        // NAVIGATE TO DASHBOARD
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => MainNavigation(
              toggleTheme: widget.toggleTheme,
              isDarkMode: widget.isDarkMode,
            ),
          ),
        );

      } else {

        // INVALID LOGIN
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              "Invalid email or password",
            ),
          ),
        );
      }

    } catch (e) {

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Error: $e"),
        ),
      );
    }

    // STOP LOADING
    if (mounted) {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      extendBodyBehindAppBar: true,

      appBar: AppBar(
        title: const Text("Login"),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),

      body: Stack(
        children: [

          // ✅ BACKGROUND IMAGE
          SizedBox.expand(
            child: Image.asset(
              "assets/images/bg.jpg",
              fit: BoxFit.cover,
            ),
          ),

          // ✅ LOGIN FORM
          Center(
            child: Padding(
              padding: const EdgeInsets.all(20),

              child: glassContainer(

                child: Form(
                  key: _formKey,

                  child: Column(
                    mainAxisSize: MainAxisSize.min,

                    children: [

                      // TITLE
                      const Text(
                        "Welcome Back",

                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),

                      const SizedBox(height: 8),

                      const Text(
                        "Login to continue",
                        style: TextStyle(
                          color: Colors.white70,
                        ),
                      ),

                      const SizedBox(height: 25),

                      // ✅ EMAIL FIELD
                      TextFormField(
                        controller: emailController,

                        style: const TextStyle(
                          color: Colors.white,
                        ),

                        decoration: InputDecoration(
                          labelText: "Email",

                          labelStyle: const TextStyle(
                            color: Colors.white,
                          ),

                          prefixIcon: const Icon(
                            Icons.email,
                            color: Colors.white,
                          ),

                          enabledBorder: OutlineInputBorder(
                            borderRadius:
                                BorderRadius.circular(15),

                            borderSide: const BorderSide(
                              color: Colors.white54,
                            ),
                          ),

                          focusedBorder: OutlineInputBorder(
                            borderRadius:
                                BorderRadius.circular(15),

                            borderSide: const BorderSide(
                              color: Colors.white,
                            ),
                          ),
                        ),

                        validator: (value) {
                          if (value == null ||
                              value.isEmpty) {
                            return "Enter email";
                          }

                          return null;
                        },
                      ),

                      const SizedBox(height: 18),

                      // ✅ PASSWORD FIELD
                      TextFormField(
                        controller: passwordController,
                        obscureText: true,

                        style: const TextStyle(
                          color: Colors.white,
                        ),

                        decoration: InputDecoration(
                          labelText: "Password",

                          labelStyle: const TextStyle(
                            color: Colors.white,
                          ),

                          prefixIcon: const Icon(
                            Icons.lock,
                            color: Colors.white,
                          ),

                          enabledBorder: OutlineInputBorder(
                            borderRadius:
                                BorderRadius.circular(15),

                            borderSide: const BorderSide(
                              color: Colors.white54,
                            ),
                          ),

                          focusedBorder: OutlineInputBorder(
                            borderRadius:
                                BorderRadius.circular(15),

                            borderSide: const BorderSide(
                              color: Colors.white,
                            ),
                          ),
                        ),

                        validator: (value) {
                          if (value == null ||
                              value.isEmpty) {
                            return "Enter password";
                          }

                          return null;
                        },
                      ),

                      const SizedBox(height: 28),

                      // ✅ LOGIN BUTTON
                      SizedBox(
                        width: double.infinity,

                        child: ElevatedButton(

                          onPressed:
                              isLoading ? null : loginUser,

                          style: ElevatedButton.styleFrom(
                            backgroundColor:
                                Colors.white.withOpacity(0.2),

                            padding:
                                const EdgeInsets.symmetric(
                              vertical: 15,
                            ),

                            shape: RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadius.circular(15),
                            ),
                          ),

                          child: isLoading

                              ? const CircularProgressIndicator(
                                  color: Colors.white,
                                )

                              : const Text(
                                  "Login",

                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                  ),
                                ),
                        ),
                      ),

                      const SizedBox(height: 12),

                      // ✅ REGISTER BUTTON
                      TextButton(

                        onPressed: () {

                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  const RegisterScreen(),
                            ),
                          );
                        },

                        child: const Text(
                          "Don't have an account? Register",

                          style: TextStyle(
                            color: Colors.white70,
                          ),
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
    );
  }
}