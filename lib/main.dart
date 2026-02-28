import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/weather_screen.dart';
import 'screens/city_detail_screen.dart';
import 'screens/map_screen.dart';
import 'models/weather_model.dart';
import 'themes/theme_manager.dart';

class _ThemeRefreshObserver extends NavigatorObserver {
  @override
  void didPush(Route route, Route? previousRoute) {
    super.didPush(route, previousRoute);
  }
}

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool _isDarkMode = false;

  void toggleTheme() {
    print('Toggle theme called');
    print('Current dark mode: $_isDarkMode');
    setState(() {
      _isDarkMode = !_isDarkMode;
      print('Dark mode changed to: $_isDarkMode');
    });
  }

  ThemeMode get _themeMode {
    return _isDarkMode ? ThemeMode.dark : ThemeMode.light;
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      key: ValueKey(_isDarkMode),
      title: 'WeatherApp',
      debugShowCheckedModeBanner: false,
      theme: ThemeManager.getLightTheme(),
      darkTheme: ThemeManager.getDarkTheme(),
      themeMode: _themeMode,
      home: HomeScreen(onThemeToggle: toggleTheme),
      routes: {
        '/weather': (context) => WeatherScreen(onThemeToggle: toggleTheme),
        '/city-detail': (context) {
          final weather = ModalRoute.of(context)!.settings.arguments as WeatherResponse;
          return CityDetailScreen(weather: weather, onThemeToggle: toggleTheme);
        },
        '/map': (context) {
          final coordinates = ModalRoute.of(context)!.settings.arguments as Coordinates;
          return MapScreen(coordinates: coordinates, onThemeToggle: toggleTheme);
        },
      },
      navigatorObservers: [
        _ThemeRefreshObserver(),
      ],
    );
  }
}


