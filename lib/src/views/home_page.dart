import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/weather_controller.dart';
import '../services/weather_service.dart';
import '../routes/app_routes.dart';

// Home screen: shows 3 predefined cities with current weather.
// Pull-to-refresh reloads all three.
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // Provide a single WeatherController instance for the app
  final WeatherController controller = Get.put(
    WeatherController(WeatherService()),
  );
  // Beginner-friendly list of cities shown on the dashboard
  final List<String> predefinedCities = <String>['Kochi', 'Chennai', 'Delhi'];

  @override
  void initState() {
    super.initState();
    // Load weather for predefined cities when screen opens
    controller.loadWeatherForCities(predefinedCities);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Weather Dashboard'),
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
        actions: <Widget>[
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () => Get.toNamed(AppRoutes.search),
          ),
        ],
      ),
      body: Obx(() {
        // Loading spinner while fetching
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        // Show error text if a request failed
        if (controller.errorMessage.isNotEmpty) {
          return Center(child: Text(controller.errorMessage.value));
        }
        return RefreshIndicator(
          onRefresh: () async {
            await controller.loadWeatherForCities(predefinedCities);
          },
          child: ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: predefinedCities.length,
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemBuilder: (BuildContext context, int index) {
              final String city = predefinedCities[index];
              final weather = controller.cityToWeather[city];
              if (weather == null) {
                return Card(
                  child: ListTile(
                    title: Text(city),
                    subtitle: const Text('No data yet. Pull to refresh.'),
                  ),
                );
              }
              return Card(
                child: ListTile(
                  title: Text(weather.cityName),
                  subtitle: Text(
                    '${weather.description} • ${weather.temperatureCelsius.toStringAsFixed(1)}°C',
                  ),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => Get.toNamed(
                    AppRoutes.details,
                    arguments: weather.cityName,
                  ),
                ),
              );
            },
          ),
        );
      }),
    );
  }
}
