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

  // loadWeatherForCities method
  // This method fetches weather data for a list of cities.
  // It returns a list of Weather objects if successful, or null if there's an error.
  // It also updates the cityToWeather map with the new data.
  // It also updates the errorMessage if there's an error.
  // It also updates the isLoading flag to false if the operation is complete.
  // It also updates the cityToWeather map with the new data.
  // It also updates the errorMessage if there's an error.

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

  // fetchSingleCity method
  // This method fetches weather data for a single city.
  // It returns a Weather object if successful, or null if there's an error.
  // It also updates the cityToWeather map with the new data.
  // It also updates the errorMessage if there's an error.
  // It also updates the isLoading flag to false if the operation is complete.
  // It also updates the cityToWeather map with the new data.
  // It also updates the errorMessage if there's an error.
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
