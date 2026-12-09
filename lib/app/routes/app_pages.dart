import 'package:get/get.dart';

import '../../pages/home_page.dart';
import '../../pages/list_item_page.dart';
import '../../pages/detail_item_page.dart';
import '../../pages/settings_page.dart';

import '../bindings/list_item_binding.dart';
import '../bindings/settings_binding.dart';

import 'app_routes.dart';

class AppPages {
  AppPages._();

  static final List<GetPage<dynamic>> pages = [
    // Halaman Home
    GetPage<dynamic>(
      name: AppRoutes.home,
      page: () => const HomePage(),
      transition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: 300),
    ),

    // Halaman List Item
    GetPage<dynamic>(
      name: AppRoutes.listItem,
      page: () => const ListItemPage(),
      binding: ListItemBinding(),
      transition: Transition.rightToLeft,
      transitionDuration: const Duration(milliseconds: 300),
    ),

    // Halaman Detail Item
    GetPage<dynamic>(
      name: AppRoutes.detailItem,
      page: () => const DetailItemPage(),
      transition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: 300),
    ),

    // Halaman Pengaturan
    GetPage<dynamic>(
      name: AppRoutes.settings,
      page: () => const SettingsPage(),
      binding: SettingsBinding(),
      transition: Transition.rightToLeft,
      transitionDuration: const Duration(milliseconds: 300),
    ),
  ];
}
