import 'package:flutter/material.dart';

import '../database/database_helper.dart';
import '../models/skill.dart';

class SkillFormScreen extends StatefulWidget {
  final Skill? skill;

  const SkillFormScreen({
    super.key,
    this.skill,
  });

  @override
  State<SkillFormScreen> createState() =>
      _SkillFormScreenState();
}

class _SkillFormScreenState
    extends State<SkillFormScreen> {

  final _formKey = GlobalKey<FormState>();

  late TextEditingController titleController;
  late TextEditingController descriptionController;

  bool isLoading = false;

  String? selectedCategory;

  final List<String> categories = [
    "Programming",
    "Design",
    "Cooking",
    "Music",
    "Gaming",
    "Photography",
    "Business",
    "Education",
  ];

  @override
  void initState() {
    super.initState();

    titleController = TextEditingController(
      text: widget.skill?.title ?? "",
    );

    descriptionController = TextEditingController(
      text: widget.skill?.description ?? "",
    );

    // SAFE CATEGORY
    if (widget.skill != null &&
        categories.contains(widget.skill!.category)) {
      selectedCategory = widget.skill!.category;
    }
  }

  // SAVE SKILL
  Future<void> saveSkill() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      isLoading = true;
    });

    try {
      final skill = Skill(
        id: widget.skill?.id,
        title: titleController.text.trim(),
        description:
            descriptionController.text.trim(),
        category:
            selectedCategory ?? "Programming",
      );

      // INSERT
      if (widget.skill == null) {
        await DatabaseHelper.instance
            .insertSkill(skill);
      }

      // UPDATE
      else {
        await DatabaseHelper.instance
            .updateSkill(skill);
      }

      if (!mounted) return;

      ScaffoldMessenger.of(context)
          .showSnackBar(
        SnackBar(
          content: Text(
            widget.skill == null
                ? "Skill Added Successfully"
                : "Skill Updated Successfully",
          ),
        ),
      );

      if (Navigator.canPop(context)) {
        Navigator.pop(context, true);
      }
    }

    catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(
        SnackBar(
          content: Text("Error: $e"),
        ),
      );
    }

    finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },

      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () {
              if (Navigator.canPop(context)) {
                Navigator.pop(context);
              }
            },
          ),

          title: Text(
            widget.skill == null
                ? "Add Skill"
                : "Edit Skill",
          ),
        ),

        body: Container(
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
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),

              child: Container(
                padding: const EdgeInsets.all(20),

                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius:
                      BorderRadius.circular(25),

                  boxShadow: [
                    BoxShadow(
                      color: Colors.black
                          .withOpacity(0.1),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),

                child: Form(
                  key: _formKey,

                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,

                    children: [

                      // TITLE
                      const Text(
                        "Share Your Skill 🚀",
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 10),

                      const Text(
                        "Teach others and grow together.",
                        style: TextStyle(
                          color: Colors.grey,
                        ),
                      ),

                      const SizedBox(height: 25),

                      // SKILL TITLE
                      TextFormField(
                        controller:
                            titleController,

                        decoration: InputDecoration(
                          labelText:
                              "Skill Title",

                          prefixIcon: const Icon(
                            Icons.star,
                          ),

                          border:
                              OutlineInputBorder(
                            borderRadius:
                                BorderRadius
                                    .circular(15),
                          ),
                        ),

                        validator: (value) {
                          if (value == null ||
                              value.trim().isEmpty) {
                            return "Enter skill title";
                          }

                          return null;
                        },
                      ),

                      const SizedBox(height: 20),

                      // DESCRIPTION
                      TextFormField(
                        controller:
                            descriptionController,

                        maxLines: 4,

                        decoration: InputDecoration(
                          labelText:
                              "Description",

                          alignLabelWithHint: true,

                          prefixIcon: const Padding(
                            padding:
                                EdgeInsets.only(
                              bottom: 70,
                            ),
                            child: Icon(
                              Icons.description,
                            ),
                          ),

                          border:
                              OutlineInputBorder(
                            borderRadius:
                                BorderRadius
                                    .circular(15),
                          ),
                        ),

                        validator: (value) {
                          if (value == null ||
                              value.trim().isEmpty) {
                            return "Enter description";
                          }

                          return null;
                        },
                      ),

                      const SizedBox(height: 20),

                      // CATEGORY
                      DropdownButtonFormField<String>(
                        value: selectedCategory,

                        decoration: InputDecoration(
                          labelText: "Category",

                          prefixIcon: const Icon(
                            Icons.category,
                          ),

                          border:
                              OutlineInputBorder(
                            borderRadius:
                                BorderRadius
                                    .circular(15),
                          ),
                        ),

                        items: categories
                            .map(
                              (category) =>
                                  DropdownMenuItem(
                                value: category,
                                child:
                                    Text(category),
                              ),
                            )
                            .toList(),

                        onChanged: (value) {
                          setState(() {
                            selectedCategory =
                                value;
                          });
                        },

                        validator: (value) {
                          if (value == null) {
                            return "Select category";
                          }

                          return null;
                        },
                      ),

                      const SizedBox(height: 30),

                      // SAVE BUTTON
                      SizedBox(
                        width: double.infinity,
                        height: 55,

                        child: ElevatedButton.icon(
                          onPressed: isLoading
                              ? null
                              : saveSkill,

                          icon: isLoading
                              ? const SizedBox(
                                  width: 20,
                                  height: 20,
                                  child:
                                      CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color:
                                        Colors.white,
                                  ),
                                )
                              : const Icon(
                                  Icons.save,
                                ),

                          label: Text(
                            isLoading
                                ? "Saving..."
                                : widget.skill ==
                                        null
                                    ? "Save Skill"
                                    : "Update Skill",
                          ),

                          style:
                              ElevatedButton.styleFrom(
                            backgroundColor:
                                Colors.blue,

                            foregroundColor:
                                Colors.white,

                            shape:
                                RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadius
                                      .circular(
                                18,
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
          ),
        ),
      ),
    );
  }
}