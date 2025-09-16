class Weather {
  final String cityName;
  final double temperatureCelsius;
  final double minTemperatureCelsius;
  final double maxTemperatureCelsius;
  final String description;
  final int humidityPercent;
  final double windSpeedMetersPerSecond;

  Weather({
    required this.cityName,
    required this.temperatureCelsius,
    required this.minTemperatureCelsius,
    required this.maxTemperatureCelsius,
    required this.description,
    required this.humidityPercent,
    required this.windSpeedMetersPerSecond,
  });

  factory Weather.fromOpenWeatherMapJson(Map<String, dynamic> json) {
    return Weather(
      cityName: json['name'] as String? ?? '',
      temperatureCelsius: (json['main']?['temp'] as num?)?.toDouble() ?? 0.0,
      minTemperatureCelsius: (json['main']?['temp_min'] as num?)?.toDouble() ?? 0.0,
      maxTemperatureCelsius: (json['main']?['temp_max'] as num?)?.toDouble() ?? 0.0,
      description: (json['weather'] is List && json['weather'].isNotEmpty)
          ? (json['weather'][0]['description'] as String? ?? '')
          : '',
      humidityPercent: (json['main']?['humidity'] as num?)?.toInt() ?? 0,
      windSpeedMetersPerSecond: (json['wind']?['speed'] as num?)?.toDouble() ?? 0.0,
    );
  }
}


