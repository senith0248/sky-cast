import 'package:flutter/material.dart';
import 'package:skycast/screens/login_screen.dart';

final ValueNotifier<ThemeMode> themeModeNotifier =
    ValueNotifier<ThemeMode>(ThemeMode.system);

void main() {
  runApp(const SkycastApp());
}

class SkycastApp extends StatelessWidget {
  const SkycastApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: themeModeNotifier,
      builder: (context, mode, _) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Skycast',

          // Light theme
          theme: ThemeData(
            useMaterial3: true,
            colorScheme: ColorScheme.fromSeed(
              seedColor: const Color(0xFF63A9FF),
              brightness: Brightness.light,
            ),
            scaffoldBackgroundColor: const Color(0xFFE6F2FF),

            appBarTheme: const AppBarTheme(
              backgroundColor: Color.fromARGB(255, 88, 141, 204),
              foregroundColor: Colors.white,
              elevation: 0,
            ),

            navigationBarTheme: const NavigationBarThemeData(
              backgroundColor: Color.fromARGB(255, 88, 141, 204),
              indicatorColor: Color(0xFFCFE6FF),
              elevation: 0,
            ),
          ),

          // Dark theme
          darkTheme: ThemeData(
  useMaterial3: true,
  brightness: Brightness.dark,

  colorScheme: ColorScheme.fromSeed(
    seedColor: const Color(0xFF63A9FF),
    brightness: Brightness.dark,
  ),

  // Deep night sky background
  scaffoldBackgroundColor: const Color(0xFF071426),

  // Top app bar (sky horizon)
  appBarTheme: const AppBarTheme(
    backgroundColor: Color(0xFF0E223D),
    foregroundColor: Colors.white,
    elevation: 0,
  ),

  // ⭐ THIS CHANGES THE BLACK CARDS
  cardTheme: const CardThemeData(
    color: Color(0xFF112B4A), // deep blue instead of black
    elevation: 0,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.all(Radius.circular(18)),
    ),
  ),

  // Bottom navigation bar
  navigationBarTheme: const NavigationBarThemeData(
    backgroundColor: Color(0xFF0E223D),
    indicatorColor: Color(0xFF2E5C9A),
    elevation: 0,
  ),
),


          // ✅ now controllable from Settings
          themeMode: mode,

          home: const LoginScreen(),
        );
      },
    );
  }
}
