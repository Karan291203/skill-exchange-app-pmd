import 'package:flutter/material.dart';

import '../database/database_helper.dart';
import '../models/skill.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int totalSkills = 0;
  int totalMatches = 0;
  int totalRequests = 0;

  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadDashboardData();
  }

  // =========================
  // LOAD SQLITE DATA
  // =========================
  Future<void> loadDashboardData() async {
    final List<Skill> skills =
        await DatabaseHelper.instance.getSkills();

    setState(() {
      totalSkills = skills.length;

      // DEMO VALUES
      // (until real tables exist)
      totalMatches = skills.length;
      totalRequests = skills.length ~/ 2;

      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color.fromARGB(255, 3, 99, 243),
              Color.fromARGB(255, 196, 39, 239),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),

        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),

            child: isLoading
                ? const Center(
                    child: CircularProgressIndicator(
                      color: Colors.white,
                    ),
                  )

                : Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,

                    children: [

                      // =========================
                      // GREETING
                      // =========================
                      Text(
                        "Good Evening 👋",
                        style: textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),

                      const SizedBox(height: 5),

                      Text(
                        "Let’s grow your skills today",
                        style: textTheme.bodyMedium?.copyWith(
                          color: Colors.white70,
                        ),
                      ),

                      const SizedBox(height: 25),

                      // =========================
                      // MATCHES
                      // =========================
                      buildCard(
                        icon: Icons.people,
                        color: Colors.blue,
                        title: "Matches",
                        subtitle:
                            "$totalMatches matches found",
                      ),

                      // =========================
                      // REQUESTS
                      // =========================
                      buildCard(
                        icon: Icons.message,
                        color: Colors.orange,
                        title: "Requests",
                        subtitle:
                            "$totalRequests pending requests",
                      ),

                      // =========================
                      // SKILLS
                      // =========================
                      buildCard(
                        icon: Icons.star,
                        color: Colors.green,
                        title: "Skills",
                        subtitle:
                            "$totalSkills skills added",
                      ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }

  // =========================
  // CARD WIDGET
  // =========================
  Widget buildCard({
    required IconData icon,
    required Color color,
    required String title,
    required String subtitle,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(16),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),

      child: Row(
        children: [

          // =========================
          // ICON
          // =========================
          CircleAvatar(
            backgroundColor: color.withOpacity(0.15),

            child: Icon(
              icon,
              color: color,
            ),
          ),

          const SizedBox(width: 15),

          // =========================
          // TEXT
          // =========================
          Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,

            children: [
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),

              const SizedBox(height: 3),

              Text(
                subtitle,
                style: const TextStyle(
                  color: Colors.black54,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}