// lib/main.dart

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'screens/onboarding_screen.dart';

void main() {

  WidgetsFlutterBinding.ensureInitialized();

  // ONLY FOR DESKTOP
  if (!kIsWeb) {

    sqfliteFfiInit();

    databaseFactory = databaseFactoryFfi;
  }

  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {

  bool isDarkMode = false;

  void toggleTheme() {

    setState(() {

      isDarkMode = !isDarkMode;
    });
  }

  @override
  Widget build(BuildContext context) {

    return MaterialApp(

      debugShowCheckedModeBanner: false,

      title: 'Skill Exchange Network',

      // LIGHT THEME
      theme: ThemeData(

        useMaterial3: true,

        brightness: Brightness.light,

        colorSchemeSeed: Colors.blue,
      ),

      // DARK THEME
      darkTheme: ThemeData(

        useMaterial3: true,

        brightness: Brightness.dark,

        colorSchemeSeed: Colors.blue,
      ),

      themeMode:
          isDarkMode
              ? ThemeMode.dark
              : ThemeMode.light,

      home: OnboardingScreen(

        toggleTheme: toggleTheme,

        isDarkMode: isDarkMode,
      ),
    );
  }
}