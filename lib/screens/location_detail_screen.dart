import 'package:flutter/material.dart';

class LocationDetailScreen extends StatelessWidget {
  const LocationDetailScreen({
    super.key,
    required this.city,
    required this.country,
    required this.tempText,
    required this.icon,
  });

  final String city;
  final String country;
  final String tempText;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("$city details")),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Icon(icon, size: 56),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("$city, $country",
                          style: Theme.of(context).textTheme.titleMedium),
                      const SizedBox(height: 6),
                      Text(tempText,
                          style: Theme.of(context)
                              .textTheme
                              .headlineMedium
                              ?.copyWith(fontWeight: FontWeight.w800)),
                      const SizedBox(height: 4),
                      const Text("Sample static detail screen"),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),

          const Card(
            child: Column(
              children: [
                ListTile(
                  leading: Icon(Icons.water_drop_outlined),
                  title: Text("Humidity"),
                  trailing: Text("90%"),
                ),
                ListTile(
                  leading: Icon(Icons.air_outlined),
                  title: Text("Wind"),
                  trailing: Text("19 km/h"),
                ),
                ListTile(
                  leading: Icon(Icons.grain_outlined),
                  title: Text("Precip"),
                  trailing: Text("6%"),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
