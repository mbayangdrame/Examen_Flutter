import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/weather_model.dart';

class WeatherService {
  // IMPORTANT: Remplacez cette valeur par votre vraie clé OpenWeatherMap.
  // Exemple: static const String apiKey = 'abcd1234...';
  static const String apiKey = '0f1baf4ab18697451425a2b35aa5d9ef'; // <-- Configurez votre clé ici
  static const String baseUrl = 'https://api.openweathermap.org/data/2.5/weather';

  final List<String> cities = [
    'Dakar,SN',
    'Thiès,SN',
    'Saint-Louis,SN',
    'Kaolack,SN',
    'Ziguinchor,SN',
    'Diourbel,SN',
    'Tambacounda,SN',
    'Kolda,SN',
    'Matam,SN',
    'Louga,SN',
    'Fatick,SN',
    'Kédougou,SN',
    'Sédhiou,SN',
    'Kaffrine,SN',
  ];

  Future<WeatherResponse> getWeatherForCity(String city) async {
    try {
      final Uri url = Uri.parse(
        '$baseUrl?q=$city&appid=$apiKey&units=metric&lang=fr',
      );

      final response = await http.get(url);

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);
        return WeatherResponse.fromJson(json);
      } else if (response.statusCode == 401) {
        throw Exception('Clé API invalide');
      } else if (response.statusCode == 404) {
        throw Exception('Ville non trouvée: $city');
      } else {
        throw Exception('Erreur: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Erreur lors de la récupération des données météo: $e');
    }
  }

  Future<List<WeatherResponse>> getAllWeather() async {
    List<WeatherResponse> results = [];
    List<Future<WeatherResponse>> futures = [];

    for (String city in cities) {
      futures.add(getWeatherForCity(city));
    }

    try {
      results = await Future.wait(futures);
    } catch (e) {
      throw Exception('Erreur lors de la récupération des données météo: $e');
    }

    return results;
  }
}
