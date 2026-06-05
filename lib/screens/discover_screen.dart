import 'package:flutter/material.dart';

import '../database/database_helper.dart';
import '../models/skill.dart';

class DiscoverScreen extends StatefulWidget {
  const DiscoverScreen({super.key});

  @override
  State<DiscoverScreen> createState() => _DiscoverScreenState();
}

class _DiscoverScreenState extends State<DiscoverScreen> {
  List<Skill> skills = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadSkills();
  }

  // =========================
  // LOAD SKILLS FROM DATABASE
  // =========================
  Future<void> loadSkills() async {
    final data = await DatabaseHelper.instance.getSkills();

    setState(() {
      skills = data;
      isLoading = false;
    });
  }

  // =========================
  // DELETE SKILL
  // =========================
  Future<void> deleteSkill(int id) async {
    await DatabaseHelper.instance.deleteSkill(id);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Skill deleted"),
      ),
    );

    loadSkills();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.blue, Colors.purple],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),

        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                // =========================
                // TITLE
                // =========================
                const Text(
                  "Discover 🔍",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(height: 20),

                // =========================
                // LOADING
                // =========================
                if (isLoading)
                  const Expanded(
                    child: Center(
                      child: CircularProgressIndicator(
                        color: Colors.white,
                      ),
                    ),
                  )

                // =========================
                // EMPTY STATE
                // =========================
                else if (skills.isEmpty)
                  const Expanded(
                    child: Center(
                      child: Text(
                        "No skills found",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                        ),
                      ),
                    ),
                  )

                // =========================
                // SKILLS LIST
                // =========================
                else
                  Expanded(
                    child: ListView.builder(
                      itemCount: skills.length,

                      itemBuilder: (context, index) {
                        final skill = skills[index];

                        return buildSkillCard(skill);
                      },
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // =========================
  // SKILL CARD
  // =========================
  Widget buildSkillCard(Skill skill) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(16),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          // =========================
          // TITLE
          // =========================
          Text(
            skill.title,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 12),

          // =========================
          // CATEGORY
          // =========================
          Row(
            children: [
              const Icon(
                Icons.category,
                color: Colors.blue,
                size: 18,
              ),

              const SizedBox(width: 6),

              Text(
                "Category: ${skill.category}",
                style: const TextStyle(fontSize: 15),
              ),
            ],
          ),

          const SizedBox(height: 10),

          // =========================
          // DESCRIPTION
          // =========================
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(
                Icons.description,
                color: Colors.green,
                size: 18,
              ),

              const SizedBox(width: 6),

              Expanded(
                child: Text(
                  skill.description,
                  style: const TextStyle(fontSize: 15),
                ),
              ),
            ],
          ),

          const SizedBox(height: 18),

          // =========================
          // BUTTONS
          // =========================
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [

              // REQUEST BUTTON
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,

                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),

                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        "Request sent for ${skill.title}",
                      ),
                    ),
                  );
                },

                child: const Text("Request"),
              ),

              const SizedBox(width: 10),

              // DELETE BUTTON
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,

                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),

                onPressed: () {
                  if (skill.id != null) {
                    deleteSkill(skill.id!);
                  }
                },

                child: const Text("Delete"),
              ),
            ],
          ),
        ],
      ),
    );
  }
}