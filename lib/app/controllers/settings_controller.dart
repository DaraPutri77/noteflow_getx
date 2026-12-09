import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class SettingsController extends GetxController {

  final GetStorage _storage = GetStorage();

  final RxBool isDarkMode = false.obs;

  @override
  void onInit() {
    super.onInit();

    // Membaca preferensi Mode Gelap.
    isDarkMode.value =
        _storage.read<bool>('darkMode') ?? false;
  }

  // Menyimpan perubahan Mode Gelap.
  Future<void> setDarkMode(bool value) async {

    isDarkMode.value = value;

    await _storage.write('darkMode', value);

    // Mengubah tema aplikasi secara langsung.
    Get.changeThemeMode(
      value ? ThemeMode.dark : ThemeMode.light,
    );
  }
}
