import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import 'app/routes/app_pages.dart';
import 'app/routes/app_routes.dart';

Future<void> main() async {

  // Memastikan Flutter siap sebelum inisialisasi.
  WidgetsFlutterBinding.ensureInitialized();

  // Inisialisasi penyimpanan lokal.
  await GetStorage.init();

  // Membaca preferensi Mode Gelap saat aplikasi dibuka.
  final GetStorage storage = GetStorage();

  final bool savedDarkMode =
      storage.read<bool>('darkMode') ?? false;

  // Menjalankan aplikasi dengan tema tersimpan.
  runApp(
    MyApp(
      initialThemeMode: savedDarkMode
          ? ThemeMode.dark
          : ThemeMode.light,
    ),
  );
}


class MyApp extends StatelessWidget {

  final ThemeMode initialThemeMode;

  const MyApp({
    super.key,
    this.initialThemeMode = ThemeMode.light,
  });

  @override
  Widget build(BuildContext context) {

    return GetMaterialApp(

      // Identitas aplikasi.
      title: 'NoteFlow',

      debugShowCheckedModeBanner: false,

      // Route awal aplikasi.
      initialRoute: AppRoutes.home,

      // Pendaftaran seluruh route.
      getPages: AppPages.pages,

      // Tema terang.
      theme: ThemeData(
        useMaterial3: true,

        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF3977B8),
          brightness: Brightness.light,
        ),

        scaffoldBackgroundColor:
        const Color(0xFFF7F9FC),
      ),

      // Tema gelap.
      darkTheme: ThemeData(
        useMaterial3: true,

        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF90CAF9),
          brightness: Brightness.dark,
        ),
      ),

      // Tema awal berdasarkan penyimpanan lokal.
      themeMode: initialThemeMode,
    );
  }
}
