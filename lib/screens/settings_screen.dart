import 'package:flutter/material.dart';

import 'home_screen.dart';
import 'forecast_screen.dart';
import 'saved_screen.dart';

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
          const Card(
            child: ListTile(
              leading: Icon(Icons.info_outline),
              title: Text("About Skycast"),
              subtitle: Text("Static UI demo for assignment requirements."),
            ),
          ),
        ],
      ),

      // ✅ Bottom nav
      bottomNavigationBar: NavigationBar(
        selectedIndex: 3, // Home=0, Forecast=1, Saved=2, Settings=3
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
