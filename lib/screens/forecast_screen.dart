import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'saved_screen.dart';
import 'settings_screen.dart';


class ForecastScreen extends StatelessWidget {
  const ForecastScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const hourly = [
      ("Now", "28°C", Icons.wb_sunny_outlined),
      ("1 PM", "29°C", Icons.wb_sunny_outlined),
      ("2 PM", "30°C", Icons.wb_sunny_outlined),
      ("3 PM", "30°C", Icons.wb_sunny_outlined),
      ("4 PM", "29°C", Icons.wb_cloudy_outlined),
      ("5 PM", "28°C", Icons.wb_cloudy_outlined),
    ];

    const daily = [
      ("Today", "30° / 25°", Icons.wb_sunny_outlined),
      ("Sat", "31° / 25°", Icons.wb_sunny_outlined),
      ("Sun", "30° / 24°", Icons.wb_cloudy_outlined),
      ("Mon", "29° / 24°", Icons.cloud_outlined),
      ("Tue", "30° / 25°", Icons.wb_sunny_outlined),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text("Forecast")),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text("Hourly", style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 10),
          SizedBox(
            height: 110,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: hourly.length,
              separatorBuilder: (_, __) => const SizedBox(width: 12),
              itemBuilder: (context, i) {
                final h = hourly[i];
                return Card(
                  child: SizedBox(
                    width: 110,
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(h.$1),
                          const SizedBox(height: 8),
                          Icon(h.$3),
                          const SizedBox(height: 8),
                          Text(h.$2, style: const TextStyle(fontWeight: FontWeight.w700)),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 20),
          Text("Next days", style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 10),

          Card(
            child: Column(
              children: [
                for (final d in daily)
                  ListTile(
                    leading: Icon(d.$3),
                    title: Text(d.$1),
                    trailing: Text(d.$2, style: const TextStyle(fontWeight: FontWeight.w700)),
                  ),
              ],
            ),
          ),
        ],
      ),
        // ✅ Bottom navigation added here
      bottomNavigationBar: NavigationBar(
        selectedIndex: 1, // Home=0, Forecast=1, Saved=2

        onDestinationSelected: (index) {
          if (index == 1) return;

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
