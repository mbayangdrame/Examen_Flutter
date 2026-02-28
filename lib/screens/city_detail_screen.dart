import 'package:flutter/material.dart';
import '../models/weather_model.dart';

class CityDetailScreen extends StatelessWidget {
  final WeatherResponse weather;
  final VoidCallback? onThemeToggle;

  const CityDetailScreen({
    super.key,
    required this.weather,
    this.onThemeToggle,
  });

  String getWeatherIcon(String iconCode) {
    final Map<String, String> iconMap = {
      '01d': '☀️', '01n': '🌙',
      '02d': '⛅', '02n': '🌤',
      '03d': '☁️', '03n': '☁️',
      '04d': '☁️', '04n': '☁️',
      '09d': '🌧', '09n': '🌧',
      '10d': '🌦', '10n': '🌧',
      '11d': '⛈', '11n': '⛈',
      '13d': '❄️', '13n': '❄️',
      '50d': '🌫', '50n': '🌫',
    };
    return iconMap[iconCode] ?? '🌤';
  }

  @override
  Widget build(BuildContext context) {
    final weather = this.weather;
    final mainWeather = weather.weather.isNotEmpty ? weather.weather[0] : null;
    final iconEmoji = mainWeather != null ? getWeatherIcon(mainWeather.icon) : '🌤';
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text(weather.name),
        elevation: 0,
        backgroundColor: Colors.transparent,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => Navigator.of(context).pop(),
        ),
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
      body: Container(
        decoration: BoxDecoration(
          gradient: isDarkMode
              ? LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    const Color(0xFF0F3460),
                    const Color(0xFF16213E),
                    const Color(0xFF1A1A2E),
                  ],
                  stops: const [0.0, 0.5, 1.0],
                )
              : LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    const Color(0xFF667EEA),
                    const Color(0xFF764BA2),
                    const Color(0xFFF093FB),
                  ],
                  stops: const [0.0, 0.5, 1.0],
                ),
        ),
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Header section with weather info
              Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(32, 120, 32, 48),
                child: Column(
                  children: [
                    // Weather icon with glow effect
                    Container(
                      width: 140,
                      height: 140,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(
                          colors: [
                            Colors.white.withValues(alpha: 0.2),
                            Colors.white.withValues(alpha: 0.05),
                          ],
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.white.withValues(alpha: 0.1),
                            blurRadius: 30,
                            spreadRadius: 10,
                          ),
                        ],
                      ),
                      child: Center(
                        child: Text(
                          iconEmoji,
                          style: const TextStyle(fontSize: 90),
                        ),
                      ),
                    ),
                    const SizedBox(height: 32),
                    // Temperature
                    Text(
                      '${weather.main.temp.toStringAsFixed(1)}°',
                      style: const TextStyle(
                        fontSize: 72,
                        fontWeight: FontWeight.w900,
                        color: Colors.white,
                        letterSpacing: -2,
                      ),
                    ),
                    const SizedBox(height: 12),
                    // Weather main
                    Text(
                      mainWeather?.main ?? 'Inconnu',
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                        letterSpacing: 0.5,
                      ),
                    ),
                    const SizedBox(height: 8),
                    // Weather description
                    Text(
                      mainWeather?.description ?? '',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.white.withValues(alpha: 0.85),
                        fontWeight: FontWeight.w400,
                        letterSpacing: 0.3,
                      ),
                    ),
                  ],
                ),
              ),
              // Details section
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: isDarkMode ? const Color(0xFF1A1A2E) : Colors.white,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(32),
                    topRight: Radius.circular(32),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: isDarkMode ? 0.3 : 0.1),
                      blurRadius: 20,
                      offset: const Offset(0, -5),
                    ),
                  ],
                ),
                padding: const EdgeInsets.all(28),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Détails section
                    Padding(
                      padding: const EdgeInsets.only(bottom: 20),
                      child: Text(
                        'Détails',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                          color: isDarkMode ? Colors.white : Colors.black87,
                          letterSpacing: 0.3,
                        ),
                      ),
                    ),
                    _buildDetailCard(
                      'Température ressentie',
                      '${weather.main.feelsLike.toStringAsFixed(1)}°C',
                      Icons.thermostat_rounded,
                      isDarkMode,
                    ),
                    const SizedBox(height: 12),
                    _buildDetailCard(
                      'Température Min',
                      '${weather.main.tempMin.toStringAsFixed(1)}°C',
                      Icons.arrow_downward_rounded,
                      isDarkMode,
                    ),
                    const SizedBox(height: 12),
                    _buildDetailCard(
                      'Température Max',
                      '${weather.main.tempMax.toStringAsFixed(1)}°C',
                      Icons.arrow_upward_rounded,
                      isDarkMode,
                    ),
                    const SizedBox(height: 12),
                    _buildDetailCard(
                      'Humidité',
                      '${weather.main.humidity}%',
                      Icons.opacity_rounded,
                      isDarkMode,
                    ),
                    const SizedBox(height: 12),
                    _buildDetailCard(
                      'Pression',
                      '${weather.main.pressure} hPa',
                      Icons.compress_rounded,
                      isDarkMode,
                    ),
                    const SizedBox(height: 32),
                    // Localisation section
                    Padding(
                      padding: const EdgeInsets.only(bottom: 20),
                      child: Text(
                        'Localisation',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                          color: isDarkMode ? Colors.white : Colors.black87,
                          letterSpacing: 0.3,
                        ),
                      ),
                    ),
                    _buildDetailCard(
                      'Latitude',
                      weather.coord.lat.toStringAsFixed(4),
                      Icons.location_on_rounded,
                      isDarkMode,
                    ),
                    const SizedBox(height: 12),
                    _buildDetailCard(
                      'Longitude',
                      weather.coord.lon.toStringAsFixed(4),
                      Icons.location_on_rounded,
                      isDarkMode,
                    ),
                    const SizedBox(height: 32),
                    // Map button
                    Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        gradient: const LinearGradient(
                          colors: [
                            Color(0xFF667EEA),
                            Color(0xFF764BA2),
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFF667EEA).withValues(alpha: 0.3),
                            blurRadius: 15,
                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),
                      child: Material(
                        color: Colors.transparent,
                        child: InkWell(
                          onTap: () {
                            Navigator.of(context).pushNamed(
                              '/map',
                              arguments: weather.coord,
                            );
                          },
                          borderRadius: BorderRadius.circular(14),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 24,
                              vertical: 16,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(
                                  Icons.map_rounded,
                                  color: Colors.white,
                                  size: 22,
                                ),
                                const SizedBox(width: 10),
                                const Text(
                                  'Voir sur la carte',
                                  style: TextStyle(
                                    fontSize: 17,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.white,
                                    letterSpacing: 0.3,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDetailCard(String label, String value, IconData icon, bool isDarkMode) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 14,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        gradient: isDarkMode
            ? LinearGradient(
                colors: [
                  Colors.white.withValues(alpha: 0.08),
                  Colors.white.withValues(alpha: 0.03),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              )
            : LinearGradient(
                colors: [
                  Colors.grey.shade50,
                  Colors.grey.shade100,
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
        border: Border.all(
          color: isDarkMode
              ? Colors.white.withValues(alpha: 0.1)
              : Colors.grey.shade200,
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(
              alpha: isDarkMode ? 0.15 : 0.08,
            ),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: const LinearGradient(
                colors: [
                  Color(0xFF667EEA),
                  Color(0xFF764BA2),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Icon(
              icon,
              color: Colors.white,
              size: 20,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: isDarkMode
                        ? Colors.white.withValues(alpha: 0.7)
                        : Colors.grey.shade600,
                    letterSpacing: 0.2,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: isDarkMode ? Colors.white : Colors.black87,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

