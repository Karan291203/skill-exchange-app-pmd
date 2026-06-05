// lib/screens/onboarding_screen.dart

import 'package:flutter/material.dart';
import 'login_screen.dart';

class OnboardingScreen extends StatefulWidget {
  final VoidCallback toggleTheme;
  final bool isDarkMode;

  const OnboardingScreen({
    super.key,
    required this.toggleTheme,
    required this.isDarkMode,
  });

  @override
  State<OnboardingScreen> createState() =>
      _OnboardingScreenState();
}

class _OnboardingScreenState
    extends State<OnboardingScreen> {

  final PageController controller =
      PageController();

  int currentIndex = 0;

  final List<Map<String, String>> data = [
    {
      "title": "Welcome to Skill Exchange",
      "desc":
          "Share your skills and learn from others",
    },
    {
      "title": "Connect with People",
      "desc":
          "Find users with skills you need",
    },
    {
      "title": "Grow Together",
      "desc":
          "Teach and learn anytime",
    },
  ];

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Skill Exchange"),

        actions: [
          IconButton(
            icon:
                const Icon(Icons.brightness_6),

            onPressed:
                widget.toggleTheme,
          ),
        ],
      ),

      body: Column(
        children: [

          // PAGE VIEW
          Expanded(
            child: PageView.builder(
              controller: controller,

              onPageChanged: (index) {
                setState(() {
                  currentIndex = index;
                });
              },

              itemCount: data.length,

              itemBuilder: (context, index) {

                return Padding(
                  padding:
                      const EdgeInsets.all(20),

                  child: Column(
                    mainAxisAlignment:
                        MainAxisAlignment.center,

                    children: [

                      const Icon(
                        Icons.people,
                        size: 120,
                      ),

                      const SizedBox(
                        height: 20,
                      ),

                      Text(
                        data[index]['title']!,

                        textAlign:
                            TextAlign.center,

                        style:
                            const TextStyle(
                          fontSize: 24,
                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),

                      const SizedBox(
                        height: 10,
                      ),

                      Text(
                        data[index]['desc']!,

                        textAlign:
                            TextAlign.center,

                        style:
                            const TextStyle(
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),

          // BUTTON
          Padding(
            padding:
                const EdgeInsets.symmetric(
              horizontal: 20,
            ),

            child: SizedBox(
              width: double.infinity,

              child: ElevatedButton(

                onPressed: () {

                  // LAST PAGE
                  if (currentIndex == 2) {

                    Navigator.pushReplacement(
                      context,

                      MaterialPageRoute(
                        builder: (_) =>
                            LoginScreen(
                          toggleTheme:
                              widget.toggleTheme,

                          isDarkMode:
                              widget.isDarkMode,
                        ),
                      ),
                    );
                  }

                  // NEXT PAGE
                  else {

                    controller.nextPage(
                      duration:
                          const Duration(
                        milliseconds: 300,
                      ),

                      curve: Curves.ease,
                    );
                  }
                },

                child: Text(
                  currentIndex == 2
                      ? "Get Started"
                      : "Next",
                ),
              ),
            ),
          ),

          const SizedBox(height: 20),
        ],
      ),
    );
  }
}