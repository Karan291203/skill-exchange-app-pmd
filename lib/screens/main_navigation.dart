import 'package:flutter/material.dart';

import 'home_screen.dart';
import 'discover_screen.dart';
import 'request_screen.dart';
import 'profile_screen.dart';
import 'skill_form_screen.dart';

class MainNavigation extends StatefulWidget {
  final bool isDarkMode;
  final VoidCallback toggleTheme;

  const MainNavigation({
    super.key,
    required this.isDarkMode,
    required this.toggleTheme,
  });

  @override
  State<MainNavigation> createState() =>
      _MainNavigationState();
}

class _MainNavigationState
    extends State<MainNavigation> {

  int currentIndex = 0;

  late final List<Widget> screens;

  @override
  void initState() {
    super.initState();

    screens = [

      // HOME
       HomeScreen(),

      // DISCOVER
       DiscoverScreen(),

      // POST SKILL
       SkillFormScreen(),

      // REQUESTS
       RequestsScreen(),

      // PROFILE
      ProfileScreen(
        isDarkMode: widget.isDarkMode,
        toggleTheme: widget.toggleTheme,
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: screens[currentIndex],

      bottomNavigationBar: BottomNavigationBar(

        currentIndex: currentIndex,

        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },

        type: BottomNavigationBarType.fixed,

        selectedItemColor: Colors.blue,

        unselectedItemColor: Colors.grey,

        items: const [

          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: "Discover",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.add_circle),
            label: "Post",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.message),
            label: "Requests",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}