import 'package:get/get.dart';
import '../views/home_page.dart';
import '../views/search_page.dart';
import '../views/details_page.dart';
import 'app_routes.dart';


// AppPages: defines all routes and their corresponding pages.

// Each route is associated with a specific widget (page).
// This ensures that when a route is requested, the correct widget is displayed.

// When the user navigates to the search route, the SearchPage widget is displayed.
// When the user navigates to the details route, the DetailsPage widget is displayed.

class AppPages {
  static final List<GetPage<dynamic>> pages = <GetPage<dynamic>>[
    GetPage(name: AppRoutes.home, page: () => const HomePage()),
    GetPage(name: AppRoutes.search, page: () => const SearchPage()),
    GetPage(name: AppRoutes.details, page: () => const DetailsPage()),
  ];
}


