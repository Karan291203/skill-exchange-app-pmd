import 'package:flutter/material.dart';

import '../database/database_helper.dart';
import '../models/skill.dart';
import 'skill_form_screen.dart';

class SkillListScreen extends StatefulWidget {
  const SkillListScreen({super.key});

  @override
  State<SkillListScreen> createState() => _SkillListScreenState();
}

class _SkillListScreenState extends State<SkillListScreen> {
  List<Skill> skills = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadSkills();
  }

  // LOAD SKILLS
  Future<void> loadSkills() async {
    if (mounted) {
      setState(() {
        isLoading = true;
      });
    }

    try {
      final data =
          await DatabaseHelper.instance.getSkills();

      if (!mounted) return;

      setState(() {
        skills = data;
      });
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            "Error loading skills: $e",
          ),
        ),
      );
    } finally {
      if (!mounted) return;

      setState(() {
        isLoading = false;
      });
    }
  }

  // DELETE SKILL
  Future<void> deleteSkill(int id) async {
    try {
      await DatabaseHelper.instance.deleteSkill(id);

      await loadSkills();

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Skill Deleted"),
        ),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Delete failed: $e"),
        ),
      );
    }
  }

  // DELETE CONFIRM
  void confirmDelete(int id) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Delete Skill"),
        content: const Text(
          "Are you sure you want to delete this skill?",
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text("Cancel"),
          ),

          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            onPressed: () async {
              Navigator.pop(context);

              await deleteSkill(id);
            },
            child: const Text("Delete"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("My Skills ⭐"),
        centerTitle: true,
      ),

      body: Container(
        width: double.infinity,

        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Colors.blue,
              Colors.purple,
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),

        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),

            child: isLoading

                // LOADING
                ? const Center(
                    child:
                        CircularProgressIndicator(
                      color: Colors.white,
                    ),
                  )

                // EMPTY STATE
                : skills.isEmpty
                    ? buildEmptyState()

                    // SKILL LIST
                    : RefreshIndicator(
                        onRefresh: loadSkills,

                        child: ListView.builder(
                          physics:
                              const AlwaysScrollableScrollPhysics(),

                          itemCount: skills.length,

                          itemBuilder: (context, index) {
                            final skill = skills[index];

                            return buildSkillCard(skill);
                          },
                        ),
                      ),
          ),
        ),
      ),

      // ADD BUTTON
      floatingActionButton:
          FloatingActionButton.extended(
        backgroundColor: Colors.white,
        foregroundColor: Colors.blue,

        icon: const Icon(Icons.add),

        label: const Text("Add Skill"),

        onPressed: () async {
          final result =
              await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) =>
                  const SkillFormScreen(),
            ),
          );

          if (result == true) {
            await loadSkills();
          }
        },
      ),
    );
  }

  // EMPTY STATE
  Widget buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment:
            MainAxisAlignment.center,

        children: [
          const Icon(
            Icons.lightbulb_outline,
            size: 90,
            color: Colors.white70,
          ),

          const SizedBox(height: 15),

          const Text(
            "No Skills Added Yet",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),

          const SizedBox(height: 8),

          const Text(
            "Tap + button to add skills",
            style: TextStyle(
              color: Colors.white70,
            ),
          ),
        ],
      ),
    );
  }

  // SKILL CARD
  Widget buildSkillCard(Skill skill) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),

      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius:
            BorderRadius.circular(22),

        boxShadow: [
          BoxShadow(
            color:
                Colors.black.withOpacity(0.08),

            blurRadius: 10,

            offset: const Offset(0, 5),
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,

        children: [

          // TITLE
          Text(
            skill.title,

            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 10),

          // DESCRIPTION
          Text(
            skill.description,

            style: TextStyle(
              color: Colors.grey.shade700,
              height: 1.4,
            ),
          ),

          const SizedBox(height: 15),

          // CATEGORY
          Container(
            padding:
                const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 6,
            ),

            decoration: BoxDecoration(
              color:
                  Colors.blue.withOpacity(0.12),

              borderRadius:
                  BorderRadius.circular(20),
            ),

            child: Text(
              skill.category,

              style: const TextStyle(
                color: Colors.blue,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),

          const SizedBox(height: 15),

          // ACTION BUTTONS
          Row(
            mainAxisAlignment:
                MainAxisAlignment.end,

            children: [

              // EDIT
              IconButton(
                icon: const Icon(
                  Icons.edit,
                  color: Colors.blue,
                ),

                onPressed: () async {
                  final result =
                      await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          SkillFormScreen(
                        skill: skill,
                      ),
                    ),
                  );

                  if (result == true) {
                    await loadSkills();
                  }
                },
              ),

              // DELETE
              IconButton(
                icon: const Icon(
                  Icons.delete,
                  color: Colors.red,
                ),

                onPressed: () {
                  if (skill.id != null) {
                    confirmDelete(skill.id!);
                  }
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}