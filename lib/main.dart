import 'package:flutter/material.dart';
import 'package:skycast/screens/login_screen.dart';


void main() {
  runApp(const SkycastApp());
}

class SkycastApp extends StatelessWidget {
  const SkycastApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Skycast',

      // Light theme
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),

      // Dark theme (required for assignment marks)
      darkTheme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
          brightness: Brightness.dark,
        ),
      ),

      // Automatically follows phone theme
      themeMode: ThemeMode.system,

      home: LoginScreen(),
    );
  }
}
