import 'package:get/get.dart';
import '../models/weather.dart';
import '../services/weather_service.dart';

class WeatherController extends GetxController {
  final WeatherService _weatherService;

  WeatherController(this._weatherService);

  // Reactive store mapping city -> latest weather
  final RxMap<String, Weather> _cityToWeather = <String, Weather>{}.obs;
  // Loading flag for Home page list
  final RxBool isLoading = false.obs;
  // Error message shown on Home when requests fail
  final RxString errorMessage = ''.obs;

  Map<String, Weather> get cityToWeather => _cityToWeather;

  /// Loads cities sequentially and stores each successful response.
  /// A failed request stops the remaining loads and sets [errorMessage].
  /// The loading flag is always cleared when the operation finishes.
  Future<void> loadWeatherForCities(List<String> cityNames) async {
    isLoading.value = true;
    errorMessage.value = '';
    try {
      // Fetch sequentially to keep flow simple for beginners
      for (final String city in cityNames) {
        final Weather weather = await _weatherService.fetchWeatherByCity(city);
        _cityToWeather[city] = weather;
      }
    } catch (e) {
      errorMessage.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }

  /// Fetches one city, caches its weather and returns the result.
  /// Returns null and records [errorMessage] when the request fails.
  /// This method does not change the home screen's loading flag.
  Future<Weather?> fetchSingleCity(String cityName) async {
    try {
      final Weather weather = await _weatherService.fetchWeatherByCity(
        cityName,
      );
      _cityToWeather[cityName] = weather;
      return weather;
    } catch (e) {
      errorMessage.value = e.toString();
      return null;
    }
  }
}
