import 'package:flutter/material.dart';
import '../models/weather_model.dart';

class MapScreen extends StatelessWidget {
  final Coordinates coordinates;
  final VoidCallback? onThemeToggle;

  const MapScreen({
    super.key,
    required this.coordinates,
    this.onThemeToggle,
  });

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Localisation'),
        actions: [
          if (onThemeToggle != null)
            IconButton(
              icon: Icon(
                isDarkMode ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
              ),
              onPressed: onThemeToggle,
            ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: Colors.grey[300],
                border: Border(
                  bottom: BorderSide(
                    color: Colors.grey[400]!,
                  ),
                ),
              ),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.location_on,
                      size: 80,
                      color: Colors.redAccent,
                    ),
                    const SizedBox(height: 24),
                    const Text(
                      'Localisation',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Lat: ${coordinates.lat.toStringAsFixed(4)}',
                      style: const TextStyle(fontSize: 18),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Lon: ${coordinates.lon.toStringAsFixed(4)}',
                      style: const TextStyle(fontSize: 18),
                    ),
                    const SizedBox(height: 32),
                    const Text(
                      '🗺️ Intégration Google Maps',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Nécessite une clé API Google Maps',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ElevatedButton.icon(
                  onPressed: () {
                    // Ouvrir dans Google Maps
                    final url =
                        'https://www.google.com/maps/?q=${coordinates.lat},${coordinates.lon}';
                    _launchURL(url);
                  },
                  icon: const Icon(Icons.open_in_browser),
                  label: const Text('Ouvrir dans Google Maps'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _launchURL(String url) async {
    // Placeholder pour URL launcher
    // URL à ouvrir: $url
  }
}

