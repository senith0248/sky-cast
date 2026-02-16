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
      ("Colombo", "Sri Lanka", "28°C", Icons.wb_sunny_outlined, "assets/places/Colombo.jpg"),
      ("Kandy", "Sri Lanka", "24°C", Icons.cloud_outlined, "assets/places/Kandy.jpg"),
      ("Galle", "Sri Lanka", "27°C", Icons.wb_cloudy_outlined, "assets/places/Galle.jpg"),
      ("Jaffna", "Sri Lanka", "29°C", Icons.wb_sunny_outlined, "assets/places/Jaffna.jpg"),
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
      body: LayoutBuilder(
  builder: (context, constraints) {
    final isTablet = constraints.maxWidth >= 700;

    // MOBILE VIEW 
    if (!isTablet) {
      return ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: saved.length,
        separatorBuilder: (_, __) => const SizedBox(height: 10),
        itemBuilder: (context, i) {
          final item = saved[i];
          return _SavedTile(item: item);
        },
      );
    }

    // 
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: saved.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 2.6,
      ),
      itemBuilder: (context, i) {
        final item = saved[i];
        return _SavedTile(item: item);
      },
    );
  },
),

       // Bottom navigation 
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
class _SavedTile extends StatelessWidget {
  final (String, String, String, IconData, String) item;

  const _SavedTile({required this.item});

  @override
  Widget build(BuildContext context) {
    return Card(
  child: Padding(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
    child: ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Container(
        width: 52,
        height: 52,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          color: Theme.of(context).colorScheme.primary.withOpacity(0.12),
        ),
        child: Icon(item.$4, size: 28, color: Theme.of(context).colorScheme.primary),
      ),
      title: Text(
        item.$1,
        style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
      ),
      subtitle: Text(item.$2),
      trailing: Text(
        item.$3,
        style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w900),
      ),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => LocationDetailScreen(
              city: item.$1,
              country: item.$2,
              tempText: item.$3,
              icon: item.$4,
              imagepath: item.$5,
            ),
          ),
        );
      },
    ),
  ),
);

  }
}

  