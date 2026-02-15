import 'package:flutter/material.dart';
import 'location_detail_screen.dart';
import 'home_screen.dart';
import 'forecast_screen.dart';
import 'settings_screen.dart';

class SavedScreen extends StatelessWidget {
  const SavedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const saved = [
      ("Colombo", "Sri Lanka", "28°C", Icons.wb_sunny_outlined),
      ("Kandy", "Sri Lanka", "24°C", Icons.cloud_outlined),
      ("Galle", "Sri Lanka", "27°C", Icons.wb_cloudy_outlined),
      ("Jaffna", "Sri Lanka", "29°C", Icons.wb_sunny_outlined),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text("Saved")),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Add location (layout only).")),
          );
        },
        child: const Icon(Icons.add),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: saved.length,
        separatorBuilder: (_, __) => const SizedBox(height: 10),
        itemBuilder: (context, i) {
          final item = saved[i];
          return Card(
            child: ListTile(
              leading: Icon(item.$4),
              title: Text("${item.$1}, ${item.$2}"),
              trailing: Text(item.$3, style: const TextStyle(fontWeight: FontWeight.w700)),
              onTap: () {
                // Master -> Detail requirement
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => LocationDetailScreen(
                      city: item.$1,
                      country: item.$2,
                      tempText: item.$3,
                      icon: item.$4,
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
       // ✅ Bottom navigation added here
      bottomNavigationBar: NavigationBar(
        selectedIndex: 2, // Home=0, Forecast=1, Saved=2, Settings=3
        onDestinationSelected: (index) {
          if (index == 2) return;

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

  