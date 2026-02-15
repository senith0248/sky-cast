import 'package:flutter/material.dart';
import 'forecast_screen.dart';
import 'saved_screen.dart';
import 'settings_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with SingleTickerProviderStateMixin {
  late final AnimationController _iconController;

  @override
  void initState() {
    super.initState();
    _iconController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
      lowerBound: 0.95,
      upperBound: 1.05,
    )..repeat(reverse: true); // subtle breathing animation
  }

  @override
  void dispose() {
    _iconController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    // Sample static content (no API/data passing needed for this assignment stage)
    const location = "Colombo, Sri Lanka";
    const temp = 28;
    const condition = "Sunny";
    const feelsLike = 31;
    const lastUpdated = "Updated: 10:45 AM";

    return Scaffold(
      appBar: AppBar(
        title: const Text("Skycast"),
        centerTitle: false,
        actions: [
          IconButton(
            tooltip: "Search location",
            onPressed: () {
              // No functionality required in this assignment stage.
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Search is not implemented (layout only).")),
              );
            },
            icon: const Icon(Icons.search),
          ),
        ],
      ),
      body: SafeArea(
        child: OrientationBuilder(
          builder: (context, orientation) {
            final isLandscape = orientation == Orientation.landscape;

            // Landscape: split into two columns (requirement: different layout on orientation change)
            if (isLandscape) {
              return Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Expanded(
                      flex: 5,
                      child: _LeftSummaryPanel(
                        theme: theme,
                        location: location,
                        temp: temp,
                        condition: condition,
                        feelsLike: feelsLike,
                        lastUpdated: lastUpdated,
                        iconController: _iconController,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      flex: 6,
                      child: _RightDetailsPanel(theme: theme),
                    ),
                  ],
                ),
              );
            }

            // Portrait: stacked (classic mobile)
            return ListView(
              padding: const EdgeInsets.all(16),
              children: [
                _TopSummaryCard(
                  theme: theme,
                  location: location,
                  temp: temp,
                  condition: condition,
                  feelsLike: feelsLike,
                  lastUpdated: lastUpdated,
                  iconController: _iconController,
                ),
                const SizedBox(height: 16),
                _StatsGrid(theme: theme),
                const SizedBox(height: 16),
                _HourlyPreview(theme: theme),
                const SizedBox(height: 16),
                _DailyPreview(theme: theme),
              ],
            );
          },
        ),
      ),
      bottomNavigationBar: NavigationBar(
  selectedIndex: 0, // Home
  onDestinationSelected: (index) {
    if (index == 0) return;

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

/// Portrait top card
class _TopSummaryCard extends StatelessWidget {
  const _TopSummaryCard({
    required this.theme,
    required this.location,
    required this.temp,
    required this.condition,
    required this.feelsLike,
    required this.lastUpdated,
    required this.iconController,
  });

  final ThemeData theme;
  final String location;
  final int temp;
  final String condition;
  final int feelsLike;
  final String lastUpdated;
  final AnimationController iconController;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 1,
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ScaleTransition(
              scale: iconController,
              child: const Icon(Icons.wb_sunny_outlined, size: 64),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(location, style: theme.textTheme.titleMedium),
                  const SizedBox(height: 6),
                  Text(
                    "$temp°C",
                    style: theme.textTheme.displaySmall?.copyWith(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 4),
                  Text("$condition • Feels like $feelsLike°C", style: theme.textTheme.bodyMedium),
                  const SizedBox(height: 8),
                  Text(lastUpdated, style: theme.textTheme.bodySmall),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Landscape left side
class _LeftSummaryPanel extends StatelessWidget {
  const _LeftSummaryPanel({
    required this.theme,
    required this.location,
    required this.temp,
    required this.condition,
    required this.feelsLike,
    required this.lastUpdated,
    required this.iconController,
  });

  final ThemeData theme;
  final String location;
  final int temp;
  final String condition;
  final int feelsLike;
  final String lastUpdated;
  final AnimationController iconController;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 1,
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(location, style: theme.textTheme.titleLarge),
            const SizedBox(height: 12),
            Row(
              children: [
                ScaleTransition(
                  scale: iconController,
                  child: const Icon(Icons.wb_sunny_outlined, size: 72),
                ),
                const SizedBox(width: 16),
                Text(
                  "$temp°C",
                  style: theme.textTheme.displayMedium?.copyWith(fontWeight: FontWeight.w800),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text("$condition • Feels like $feelsLike°C", style: theme.textTheme.bodyLarge),
            const SizedBox(height: 10),
            Text(lastUpdated, style: theme.textTheme.bodySmall),
            const Spacer(),
            FilledButton.icon(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Refresh not implemented (layout only).")),
                );
              },
              icon: const Icon(Icons.refresh),
              label: const Text("Refresh"),
            ),
          ],
        ),
      ),
    );
  }
}

/// Landscape right side: details + lists
class _RightDetailsPanel extends StatelessWidget {
  const _RightDetailsPanel({required this.theme});
  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        _StatsGrid(theme: theme),
        const SizedBox(height: 16),
        _HourlyPreview(theme: theme),
        const SizedBox(height: 16),
        _DailyPreview(theme: theme),
      ],
    );
  }
}

/// 3 stat cards (very Material)
class _StatsGrid extends StatelessWidget {
  const _StatsGrid({required this.theme});
  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    // Use Wrap so it adapts across widths nicely
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: const [
        _StatCard(icon: Icons.water_drop_outlined, label: "Humidity", value: "90%"),
        _StatCard(icon: Icons.air_outlined, label: "Wind", value: "19 km/h"),
        _StatCard(icon: Icons.grain_outlined, label: "Precip", value: "6%"),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SizedBox(
      width: 220, // good for phone; Wrap will flow on small screens
      child: Card(
        elevation: 1,
        child: ListTile(
          leading: Icon(icon),
          title: Text(label, style: theme.textTheme.titleSmall),
          trailing: Text(
            value,
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
        ),
      ),
    );
  }
}

/// Horizontal scrollable hourly preview (ticks "scrollable list")
class _HourlyPreview extends StatelessWidget {
  const _HourlyPreview({required this.theme});
  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    const hours = [
      ("Now", 28, Icons.wb_sunny_outlined),
      ("1 PM", 29, Icons.wb_sunny_outlined),
      ("2 PM", 30, Icons.wb_sunny_outlined),
      ("3 PM", 30, Icons.wb_sunny_outlined),
      ("4 PM", 29, Icons.wb_sunny_outlined),
      ("5 PM", 28, Icons.wb_cloudy_outlined),
    ];

    return Card(
      elevation: 1,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Hourly forecast", style: theme.textTheme.titleMedium),
            const SizedBox(height: 12),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: hours.map((h) {
                  final label = h.$1;
                  final t = h.$2;
                  final icon = h.$3;
                  return Padding(
                    padding: const EdgeInsets.only(right: 12),
                    child: _HourlyChip(label: label, temp: t, icon: icon),
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HourlyChip extends StatelessWidget {
  const _HourlyChip({
    required this.label,
    required this.temp,
    required this.icon,
  });

  final String label;
  final int temp;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      width: 96,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest.withOpacity(0.6),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Text(label, style: theme.textTheme.labelMedium),
          const SizedBox(height: 8),
          Icon(icon),
          const SizedBox(height: 8),
          Text("$temp°C", style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}

/// Vertical list preview (another list example)
class _DailyPreview extends StatelessWidget {
  const _DailyPreview({required this.theme});
  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    const days = [
      ("Today", 30, 25, Icons.wb_sunny_outlined),
      ("Sat", 31, 25, Icons.wb_sunny_outlined),
      ("Sun", 30, 24, Icons.wb_cloudy_outlined),
      ("Mon", 29, 24, Icons.cloud_outlined),
      ("Tue", 30, 25, Icons.wb_sunny_outlined),
    ];

    return Card(
      elevation: 1,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 6),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Next days", style: theme.textTheme.titleMedium),
            const SizedBox(height: 8),
            ...days.map((d) {
              return ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Icon(d.$4),
                title: Text(d.$1),
                trailing: Text(
                  "${d.$2}° / ${d.$3}°",
                  style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
