class AppConstants {

  static const List<String> waitingMessages = [
    'Nous téléchargeons les données... 📥',
    'C\'est presque fini... ⏳',
    'Plus que quelques secondes avant d\'avoir le résultat... 🎯',
  ];

  static const int progressDuration = 15;
  static const int messageDuration = 4;

  static const String appTitle = 'WeatherApp';
  static const String homeTitle = 'Bienvenue dans WeatherApp! 🌍';
  static const String homeSubtitle =
      'Découvrez la météo en temps réel pour les plus grandes villes du monde.';
  static const String startButtonText = 'Lancer l\'expérience';
  static const String restartButtonText = 'Recommencer';
  static const String retryButtonText = 'Réessayer';
  static const String backButtonText = 'Retour';
  static const String errorTitle = 'Une erreur est survenue';
  static const String mapButtonText = 'Voir sur la carte';
  static const String weatherScreenTitle = 'Météo en Temps Réel';

  static const Map<String, String> weatherIcons = {
    '01d': '☀️',
    '01n': '🌙',
    '02d': '⛅',
    '02n': '🌤',
    '03d': '☁️',
    '03n': '☁️',
    '04d': '☁️',
    '04n': '☁️',
    '09d': '🌧',
    '09n': '🌧',
    '10d': '🌦',
    '10n': '🌧',
    '11d': '⛈',
    '11n': '⛈',
    '13d': '❄️',
    '13n': '❄️',
    '50d': '🌫',
    '50n': '🌫',
  };

  static String getWeatherIcon(String iconCode) {
    return weatherIcons[iconCode] ?? '🌤';
  }
}

