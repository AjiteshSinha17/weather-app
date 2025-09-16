import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';

// Controller responsible for managing search history persisted in Hive.
class SearchController extends GetxController {
  Box<String>? _historyBox; // Hive box handle (lazy-initialized)
  final RxList<String> history = <String>[].obs; // Reactive list for UI

  @override
  void onInit() {
    super.onInit();
    try {
      _historyBox = Hive.box<String>('search_history');
      // Load existing values newest-first
      history.assignAll(_historyBox!.values.toList().reversed);
    } catch (_) {
      // Box might not yet be opened; main() opens it before app start.
    }
  }

  // Save a city into history (de-duplicated, most-recent last)
  void addToHistory(String cityName) {
    if (cityName.trim().isEmpty) return;
    final Box<String> box = _historyBox ?? Hive.box<String>('search_history');
    final List<String> current = box.values.toList();
    if (current.contains(cityName)) {
      // Move to end as most recent
      current.remove(cityName);
    }
    current.add(cityName);
    box.clear();
    for (final String item in current) {
      box.add(item);
    }
    history.assignAll(box.values.toList().reversed);
  }
}
