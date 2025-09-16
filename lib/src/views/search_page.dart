import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/search_controller.dart' as sc;
import '../controllers/weather_controller.dart';
import '../routes/app_routes.dart';

// Search screen: lets user find a city and view its weather.
// Also shows persistent search history from Hive below the search bar.
class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final TextEditingController _textController = TextEditingController();
  final sc.SearchController _searchController = Get.put(sc.SearchController());
  final WeatherController _weatherController = Get.find<WeatherController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Search City')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: <Widget>[
            Row(
              children: <Widget>[
                Expanded(
                  child: TextField(
                    controller: _textController,
                    decoration: const InputDecoration(
                      hintText: 'Enter city name',
                      border: OutlineInputBorder(),
                    ),
                    onSubmitted: _onSubmit,
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: () => _onSubmit(_textController.text),
                  child: const Icon(Icons.search),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Search history',
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              // Rebuilds automatically when history changes
              child: Obx(() {
                final List<String> items = _searchController.history;
                if (items.isEmpty) {
                  return const Center(child: Text('No history yet'));
                }
                return ListView.separated(
                  itemCount: items.length,
                  separatorBuilder: (_, __) => const Divider(height: 1),
                  itemBuilder: (BuildContext context, int index) {
                    final String city = items[index];
                    return ListTile(
                      title: Text(city),
                      onTap: () {
                        _navigateToDetails(city);
                      },
                    );
                  },
                );
              }),
            ),
          ],
        ),
      ),
    );
  }

  // Called when the user searches for a city
  void _onSubmit(String value) async {
    final String city = value.trim();
    if (city.isEmpty) return;
    final result = await _weatherController.fetchSingleCity(city);
    if (result != null) {
      _searchController.addToHistory(city);
      _navigateToDetails(city);
    } else {
      Get.snackbar('Error', 'Could not load weather for $city');
    }
  }

  // Navigate to details page for the provided city
  void _navigateToDetails(String city) {
    Get.toNamed(AppRoutes.details, arguments: city);
  }
}
