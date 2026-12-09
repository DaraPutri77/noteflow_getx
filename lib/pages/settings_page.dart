import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../app/controllers/settings_controller.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {

    // Mengambil controller dari SettingsBinding.
    final SettingsController controller =
    Get.find<SettingsController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Pengaturan',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [

            const Text(
              'Preferensi Aplikasi',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              'Atur tampilan dan preferensi NoteFlow sesuai kebutuhan.',
              style: TextStyle(
                color: Theme.of(context)
                    .colorScheme
                    .onSurfaceVariant,
              ),
            ),

            const SizedBox(height: 24),

            // Pengaturan Mode Gelap.
            Card(
              child: Obx(
                    () => SwitchListTile(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),

                  secondary: Icon(
                    controller.isDarkMode.value
                        ? Icons.dark_mode
                        : Icons.light_mode,
                  ),

                  title: const Text(
                    'Mode Gelap',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  subtitle: Text(
                    controller.isDarkMode.value
                        ? 'Mode gelap sedang aktif'
                        : 'Mode terang sedang aktif',
                  ),

                  value: controller.isDarkMode.value,

                  onChanged: (value) {
                    controller.setDarkMode(value);
                  },
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Informasi penyimpanan.
            Card(
              child: const ListTile(
                leading: Icon(Icons.storage_outlined),
                title: Text(
                  'Penyimpanan Lokal',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                subtitle: Text(
                  'Preferensi aplikasi disimpan menggunakan GetStorage.',
                ),
              ),
            ),

            const SizedBox(height: 16),

            Card(
              child: const ListTile(
                leading: Icon(Icons.info_outline),
                title: Text(
                  'Tentang Aplikasi',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                subtitle: Text(
                  'NoteFlow - Aplikasi Catatan dengan Navigasi GetX.',
                ),
              ),
            ),

            const SizedBox(height: 30),

            Center(
              child: Text(
                'NoteFlow Version 1.0.0',
                style: TextStyle(
                  color: Theme.of(context)
                      .colorScheme
                      .onSurfaceVariant,
                  fontSize: 12,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
