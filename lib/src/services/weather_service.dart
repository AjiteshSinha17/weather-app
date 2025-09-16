import 'dart:convert';
import 'package:http/http.dart' as http;
import '../utils/api_config.dart';
import '../models/weather.dart';

// Service layer: handles network calls to OpenWeatherMap.
// Returns parsed model objects and throws on errors.
class WeatherService {
  // Base URL parts used to build the request URI
  final String _host = 'api.openweathermap.org';
  final String _path = '/data/2.5/weather';

  // Fetch current weather for a given city name.
  // Example input: "Delhi" -> makes GET https://api.openweathermap.org/data/2.5/weather?q=Delhi&appid=KEY&units=metric
  Future<Weather> fetchWeatherByCity(String cityName) async {
    final String apiKey = ApiConfig.openWeatherApiKey; // set in api_config.dart

    // Build a safe HTTPS URI where query parameters are encoded automatically.
    final Uri uri = Uri.https(_host, _path, <String, String>{
      'q': cityName,
      'appid': apiKey,
      'units': 'metric',
    });

    try {
      // Perform the HTTP GET request
      final http.Response response = await http.get(uri);

      // On success (HTTP 200), decode JSON and map it to our Weather model
      if (response.statusCode == 200) {
        final Map<String, dynamic> data =
            jsonDecode(response.body) as Map<String, dynamic>;
        return Weather.fromOpenWeatherMapJson(data);
      }

      // Otherwise, log body for debugging and throw an error for the UI layer
      print('OpenWeather error ${response.statusCode}: ${response.body}');
      throw Exception(
        'Failed to fetch weather for $cityName (status: ${response.statusCode})',
      );
    } catch (e) {
      // Network/decoding errors
      print('Weather fetch error: $e');
      throw Exception('Unable to fetch weather data. Please try again.');
    }
  }
}
