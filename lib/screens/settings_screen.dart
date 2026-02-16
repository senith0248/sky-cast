import 'package:flutter/material.dart';

import 'home_screen.dart';
import 'forecast_screen.dart';
import 'saved_screen.dart';
import 'login_screen.dart'; 
import 'package:skycast/main.dart'; 

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  String _units = "Celsius (°C)";
  bool _alerts = true;

  @override
  Widget build(BuildContext context) {
    final isDark = themeModeNotifier.value == ThemeMode.dark;

    return Scaffold(
      appBar: AppBar(title: const Text("Settings")),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                children: [
                  DropdownButtonFormField<String>(
                    value: _units,
                    items: const [
                      DropdownMenuItem(value: "Celsius (°C)", child: Text("Celsius (°C)")),
                      DropdownMenuItem(value: "Fahrenheit (°F)", child: Text("Fahrenheit (°F)")),
                    ],
                    onChanged: (v) => setState(() => _units = v ?? _units),
                    decoration: const InputDecoration(
                      labelText: "Units",
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  SwitchListTile(
                    value: _alerts,
                    onChanged: (v) => setState(() => _alerts = v),
                    title: const Text("Weather alerts"),
                    subtitle: const Text("Example setting (no functionality)."),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 12),

          // Dark Mode toggle
          Card(
              surfaceTintColor: Colors.transparent,
            child: SwitchListTile(
              value: isDark,
              onChanged: (v) {
                themeModeNotifier.value = v ? ThemeMode.dark : ThemeMode.light;
                setState(() {});
              },
              title: const Text("Dark mode"),
              subtitle: const Text("Switch between light and dark."),
              secondary: const Icon(Icons.dark_mode_outlined),
            ),
          ),

          const SizedBox(height: 12),

          // Logout
          Card(
            surfaceTintColor: Colors.transparent,
            child: ListTile(
              leading: const Icon(Icons.logout),
              title: const Text("Logout"),
              subtitle: const Text("Return to login screen"),
              onTap: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => const LoginScreen()),
                  (route) => false,
                );
              },
            ),
          ),

          const SizedBox(height: 12),

          const Card(
            child: ListTile(
              leading: Icon(Icons.info_outline),
              title: Text("About Skycast"),
              subtitle: Text("Static UI demo."),
            ),
          ),
        ],
      ),

      bottomNavigationBar: NavigationBar(
        selectedIndex: 3,
        onDestinationSelected: (index) {
          if (index == 3) return;

          final pages = [
            const HomeScreen(),
            const ForecastScreen(),
            const SavedScreen(),
            const SettingsScreen(),
          ];

          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => pages[index]),
          );
        },
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), label: "Home"),
          NavigationDestination(icon: Icon(Icons.calendar_month_outlined), label: "Forecast"),
          NavigationDestination(icon: Icon(Icons.bookmark_outline), label: "Saved"),
          NavigationDestination(icon: Icon(Icons.settings_outlined), label: "Settings"),
        ],
      ),
    );
  }
}
