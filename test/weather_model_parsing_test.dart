import 'package:flutter_test/flutter_test.dart';
import 'package:weather_app/src/models/weather.dart';

void main() {
  test('parses metric weather data from integer and decimal values', () {
    final weather = Weather.fromOpenWeatherMapJson({
      'name': 'Delhi',
      'main': {'temp': 24, 'temp_min': 20.5, 'temp_max': 28, 'humidity': 65},
      'weather': [{'description': 'clear sky'}],
      'wind': {'speed': 3.5},
    });
    expect(weather.cityName, 'Delhi');
    expect(weather.temperatureCelsius, 24.0);
    expect(weather.minTemperatureCelsius, 20.5);
    expect(weather.maxTemperatureCelsius, 28.0);
    expect(weather.humidityPercent, 65);
    expect(weather.description, 'clear sky');
    expect(weather.windSpeedMetersPerSecond, 3.5);
  });

  test('uses defaults when optional weather data is absent', () {
    final weather = Weather.fromOpenWeatherMapJson({'weather': []});
    expect(weather.cityName, isEmpty);
    expect(weather.description, isEmpty);
    expect(weather.temperatureCelsius, 0.0);
    expect(weather.minTemperatureCelsius, 0.0);
    expect(weather.maxTemperatureCelsius, 0.0);
    expect(weather.humidityPercent, 0);
    expect(weather.windSpeedMetersPerSecond, 0.0);
  });
}
