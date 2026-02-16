import 'package:flutter/material.dart';

class LocationDetailScreen extends StatelessWidget {
  final String city;
  final String country;
  final String tempText;
  final IconData icon;
  final String imagepath;

  const LocationDetailScreen({
    super.key,
    required this.city,
    required this.country,
    required this.tempText,
    required this.icon,
    required this.imagepath,
  });

  String _getImage() {
    switch (city.toLowerCase()) {
      case "colombo":
        return "assets/places/Colombo.jpg";
      case "kandy":
        return "assets/places/kandy.jpg";
      case "galle":
        return "assets/places/galle.jpeg";
      case "jaffna":
        return "assets/places/jaffna.jpeg";
      default:
        return "assets/places/Colombo.jpg";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Location details")),

      body: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth >= 700;

          // MOBILE
          if (!isWide) {
            return ListView(
              padding: const EdgeInsets.all(16),
              children: [
                _topCard(context),
                const SizedBox(height: 16),
                _statsCard(),
              ],
            );
          }

          // TABLET / LANDSCAPE
          return Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: _topCard(context)),
                const SizedBox(width: 16),
                Expanded(child: _statsCard()),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _topCard(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          // IMAGE HEADER
          SizedBox(
            height: 170,
            width: double.infinity,
            child: Image.asset(
              _getImage(),
              fit: BoxFit.cover,
            ),
          ),

          // WEATHER INFO
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Icon(icon, size: 56),
                const SizedBox(width: 12),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "$city, $country",
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        tempText,
                        style: Theme.of(context)
                            .textTheme
                            .displaySmall
                            ?.copyWith(fontWeight: FontWeight.w800),
                      ),
                      const SizedBox(height: 4),
                      const Text("Partly cloudy throughout the day"),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _statsCard() {
    return const Card(
      child: Column(
        children: [
          ListTile(
            leading: Icon(Icons.thermostat_outlined),
            title: Text("Feels Like"),
            trailing: Text("31°C"),
          ),
          Divider(height: 1),
          ListTile(
            leading: Icon(Icons.water_drop_outlined),
            title: Text("Humidity"),
            trailing: Text("90%"),
          ),
          Divider(height: 1),
          ListTile(
            leading: Icon(Icons.air_outlined),
            title: Text("Wind"),
            trailing: Text("19 km/h"),
          ),
          Divider(height: 1),
          ListTile(
            leading: Icon(Icons.grain_outlined),
            title: Text("Precipitation"),
            trailing: Text("6%"),
          ),
        ],
      ),
    );
  }
}
