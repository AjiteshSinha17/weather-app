import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/weather_controller.dart';

// Details screen: shows full weather details for a selected city.
class DetailsPage extends StatelessWidget {
  const DetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final String city = Get.arguments as String? ?? '';
    final WeatherController controller = Get.find<WeatherController>();

    return Scaffold(
      appBar: AppBar(
        title: Text(city.isEmpty ? 'Details' : city),
        foregroundColor: Colors.white,
        backgroundColor: Colors.transparent,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: <Color>[Color(0xFF3A7BD5), Color(0xFF00D2FF)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: Obx(() {
        final weather = controller.cityToWeather[city];
        if (weather == null) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                const Text('No data'),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: () async {
                    await controller.fetchSingleCity(city);
                  },
                  child: const Text('Retry'),
                ),
              ],
            ),
          );
        }
        return RefreshIndicator(
          onRefresh: () async {
            await controller.fetchSingleCity(city);
          },
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: <Widget>[
              Text(
                weather.cityName,
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 8),
              Text(
                '${weather.temperatureCelsius.toStringAsFixed(1)}°C • ${weather.description}',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 16),
              _InfoRow(
                label: 'Min',
                value: '${weather.minTemperatureCelsius.toStringAsFixed(1)}°C',
              ),
              _InfoRow(
                label: 'Max',
                value: '${weather.maxTemperatureCelsius.toStringAsFixed(1)}°C',
              ),
              _InfoRow(label: 'Humidity', value: '${weather.humidityPercent}%'),
              _InfoRow(
                label: 'Wind',
                value:
                    '${weather.windSpeedMetersPerSecond.toStringAsFixed(1)} m/s',
              ),
            ],
          ),
        );
      }),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _InfoRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          Text(label, style: Theme.of(context).textTheme.titleMedium),
          Text(value, style: Theme.of(context).textTheme.titleMedium),
        ],
      ),
    );
  }
}
