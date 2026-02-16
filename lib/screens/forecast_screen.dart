import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'saved_screen.dart';
import 'settings_screen.dart';


class ForecastScreen extends StatelessWidget {
  const ForecastScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).padding.bottom;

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
        padding: EdgeInsets.fromLTRB(16, 16, 16,16 + kBottomNavigationBarHeight + bottomInset),
        children: [
          Text("Hourly", style: Theme.of(context).textTheme.titleMedium),
          LayoutBuilder(
  builder: (context, constraints) {
    final isWide = constraints.maxWidth >= 700;

    if (!isWide) {
      // mobile layout
      return SizedBox(
        height: 110,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          itemCount: hourly.length,
          separatorBuilder: (_, __) => const SizedBox(width: 12),
          itemBuilder: (context, i) {
            final h = hourly[i];
            return _HourlyCard(label: h.$1, temp: h.$2, icon: h.$3);
          },
        ),
      );
    }

    // wide layout
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: hourly.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 1.8,
      ),
      itemBuilder: (context, i) {
        final h = hourly[i];
        return _HourlyCard(label: h.$1, temp: h.$2, icon: h.$3);
      },
    );
  },
),


          const SizedBox(height: 20),
          Text("Next days", style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 10),

          Card(
            surfaceTintColor: Colors.transparent,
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
          const SizedBox(height: 28),
          Card(
      child: Column(
        children: const [
          ListTile(
            leading: Icon(Icons.wb_twilight_outlined),
            title: Text("Sunrise"),
            trailing: Text("6:01 AM"),
          ),
          Divider(height: 0),
          ListTile(
            leading: Icon(Icons.nights_stay_outlined),
            title: Text("Sunset"),
            trailing: Text("6:22 PM"),
          ),
          Divider(height: 0),
          ListTile(
            leading: Icon(Icons.wb_sunny_outlined),
            title: Text("UV Index"),
            trailing: Text("Moderate"),
          ),
        ],
      ),
    ),

    const SizedBox(height: 80), // keeps bottom nav from covering content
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
class _HourlyCard extends StatelessWidget {
  final String label;
  final String temp;
  final IconData icon;

  const _HourlyCard({
    required this.label,
    required this.temp,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
    surfaceTintColor: Colors.transparent,
     child: Padding(
  padding: const EdgeInsets.all(12),
  child: Column(
    mainAxisSize: MainAxisSize.min, 
    children: [
      Text(
        label,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      const SizedBox(height: 6),
      Icon(
        icon,
        size: 20, 
      ),
      const SizedBox(height: 6),
      Text(
        temp,
        style: const TextStyle(fontWeight: FontWeight.w700),
        maxLines: 1,
      ),
    ],
  ),
),

    );
  }
}
