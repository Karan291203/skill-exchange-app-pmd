import 'package:flutter/material.dart';

import '../models/user.dart';
import 'skill_list_screen.dart';
import 'login_screen.dart';

class ProfileScreen extends StatefulWidget {
  final bool isDarkMode;
  final VoidCallback toggleTheme;

  const ProfileScreen({
    super.key,
    required this.isDarkMode,
    required this.toggleTheme,
  });

  @override
  State<ProfileScreen> createState() =>
      _ProfileScreenState();
}

class _ProfileScreenState
    extends State<ProfileScreen> {

  User? user;

  @override
  void initState() {
    super.initState();

    loadUser();
  }

  // LOAD CURRENT LOGGED USER
  void loadUser() {
    setState(() {
      user = LoginScreen.currentUser;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
          child: Padding(
            padding: const EdgeInsets.all(16),

            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,

                children: [

                  // TITLE
                  const Text(
                    "Profile 👤",
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight:
                          FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),

                  const SizedBox(height: 20),

                  // USER CARD
                  Container(
                    width: double.infinity,
                    padding:
                        const EdgeInsets.all(20),

                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius:
                          BorderRadius.circular(
                              20),
                      boxShadow: const [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 10,
                          offset: Offset(0, 5),
                        ),
                      ],
                    ),

                    child: Column(
                      children: [

                        const CircleAvatar(
                          radius: 40,
                          backgroundColor:
                              Colors.blue,
                          child: Icon(
                            Icons.person,
                            size: 40,
                            color: Colors.white,
                          ),
                        ),

                        const SizedBox(height: 12),

                        Text(
                          user?.name ??
                              "Guest User",
                          style:
                              const TextStyle(
                            fontSize: 20,
                            fontWeight:
                                FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 5),

                        Text(
                          user?.email ??
                              "No Email",
                          style:
                              const TextStyle(
                            color: Colors.grey,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 25),

                  // MY SKILLS
                  buildSkillsOption(context),

                  // EDIT PROFILE
                  buildOption(
                    Icons.edit,
                    "Edit Profile",
                    onTap: () {
                      ScaffoldMessenger.of(
                              context)
                          .showSnackBar(
                        const SnackBar(
                          content: Text(
                            "Edit Profile Coming Soon",
                          ),
                        ),
                      );
                    },
                  ),

                  // TOGGLE THEME
                  buildOption(
                    Icons.dark_mode,
                    widget.isDarkMode
                        ? "Dark Mode Enabled"
                        : "Light Mode Enabled",
                    onTap: () {
                      widget.toggleTheme();
                    },
                  ),

                  const SizedBox(height: 30),

                  // LOGOUT BUTTON
                  SizedBox(
                    width: double.infinity,

                    child: ElevatedButton.icon(
                      style:
                          ElevatedButton.styleFrom(
                        backgroundColor:
                            Colors.red,
                        padding:
                            const EdgeInsets
                                .symmetric(
                          vertical: 14,
                        ),
                        shape:
                            RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius
                                  .circular(15),
                        ),
                      ),

                      icon: const Icon(
                        Icons.logout,
                        color: Colors.white,
                      ),

                      label: const Text(
                        "Logout",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                        ),
                      ),

                      onPressed: () {

                        // CLEAR CURRENT USER
                        LoginScreen.currentUser =
                            null;

                        // GO TO LOGIN
                        Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                LoginScreen(
                              toggleTheme:
                                  widget
                                      .toggleTheme,
                              isDarkMode:
                                  widget
                                      .isDarkMode,
                            ),
                          ),
                          (route) => false,
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // MY SKILLS OPTION
  Widget buildSkillsOption(
      BuildContext context) {

    return Container(
      margin:
          const EdgeInsets.only(bottom: 15),

      padding: const EdgeInsets.all(16),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius:
            BorderRadius.circular(15),
      ),

      child: Row(
        children: [

          CircleAvatar(
            backgroundColor:
                Colors.blue.withOpacity(0.15),

            child: const Icon(
              Icons.star,
              color: Colors.blue,
            ),
          ),

          const SizedBox(width: 15),

          const Expanded(
            child: Text(
              "My Skills",
              style: TextStyle(
                fontSize: 16,
                fontWeight:
                    FontWeight.w500,
              ),
            ),
          ),

          IconButton(
            icon: const Icon(
              Icons.add,
              color: Colors.blue,
            ),

            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      const SkillListScreen(),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  // NORMAL OPTION TILE
  Widget buildOption(
    IconData icon,
    String title, {
    VoidCallback? onTap,
  }) {

    return GestureDetector(
      onTap: onTap,

      child: Container(
        margin:
            const EdgeInsets.only(bottom: 15),

        padding: const EdgeInsets.all(16),

        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius:
              BorderRadius.circular(15),
        ),

        child: Row(
          children: [

            CircleAvatar(
              backgroundColor:
                  Colors.blue.withOpacity(
                      0.15),

              child: Icon(
                icon,
                color: Colors.blue,
              ),
            ),

            const SizedBox(width: 15),

            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                ),
              ),
            ),

            const Icon(
              Icons.arrow_forward_ios,
              size: 16,
              color: Colors.grey,
            ),
          ],
        ),
      ),
    );
  }
}