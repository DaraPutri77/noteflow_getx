import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../app/controllers/list_item_controller.dart';
import '../app/routes/app_routes.dart';

class ListItemPage extends StatelessWidget {
  const ListItemPage({super.key});

  @override
  Widget build(BuildContext context) {

    // Mengambil controller yang sudah didaftarkan
    // secara otomatis melalui ListItemBinding.
    final ListItemController controller =
    Get.find<ListItemController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Daftar Catatan',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              const Text(
                'Semua Catatan',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                'Pilih salah satu catatan untuk melihat detailnya.',
                style: TextStyle(
                  fontSize: 14,
                ),
              ),

              const SizedBox(height: 20),

              // Menampilkan jumlah catatan.
              Obx(
                    () => Text(
                  'Total ${controller.totalItems} catatan tersedia',
                  style: TextStyle(
                    color: Theme.of(context)
                        .colorScheme.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),

              const SizedBox(height: 12),

              // Menampilkan daftar catatan secara reaktif.
              Expanded(
                child: Obx(() {

                  final items = controller.items;

                  if (items.isEmpty) {
                    return const Center(
                      child: Text(
                        'Belum ada catatan.',
                      ),
                    );
                  }

                  return ListView.separated(
                    itemCount: items.length,

                    separatorBuilder: (context, index) {
                      return const SizedBox(height: 12);
                    },

                    itemBuilder: (context, index) {

                      final item = items[index];

                      return Card(
                        elevation: 2,
                        shape: RoundedRectangleBorder(
                          borderRadius:
                          BorderRadius.circular(16),
                        ),

                        child: ListTile(
                          contentPadding:
                          const EdgeInsets.all(14),

                          leading: CircleAvatar(
                            backgroundColor:
                            Theme.of(context)
                                .colorScheme
                                .primaryContainer,
                            child: Icon(
                              Icons.note_alt_outlined,
                              color: Theme.of(context)
                                  .colorScheme
                                  .onPrimaryContainer,
                            ),
                          ),

                          title: Text(
                            item.name,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          subtitle: Padding(
                            padding: const EdgeInsets.only(
                              top: 6,
                            ),
                            child: Text(
                              item.description,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),

                          trailing: const Icon(
                            Icons.arrow_forward_ios,
                            size: 18,
                          ),

                          // Navigasi ke Detail Item
                          // sekaligus mengirim data.
                          onTap: () {
                            Get.toNamed(
                              AppRoutes.detailItem,
                              arguments: item.toArguments(),
                            );
                          },
                        ),
                      );
                    },
                  );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
