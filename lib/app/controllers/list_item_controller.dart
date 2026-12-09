import 'package:get/get.dart';

import '../models/note_item.dart';

class ListItemController extends GetxController {

  // Daftar catatan menggunakan Observable List.
  final RxList<NoteItem> items = <NoteItem>[
    const NoteItem(
      name: 'Belanja Bulanan',
      description:
      'Membeli beras, telur, minyak goreng, gula, dan kebutuhan dapur lainnya.',
    ),
    const NoteItem(
      name: 'Tugas Kuliah',
      description:
      'Menyelesaikan tugas praktikum Mobile Programming menggunakan Flutter dan GetX.',
    ),
    const NoteItem(
      name: 'Jadwal Belajar',
      description:
      'Belajar pemrograman Flutter, memahami navigasi GetX, dan mengembangkan aplikasi.',
    ),
    const NoteItem(
      name: 'Rencana Proyek',
      description:
      'Membuat rancangan aplikasi, menyusun fitur, dan menyelesaikan proyek akhir kelompok.',
    ),
    const NoteItem(
      name: 'Catatan Harian',
      description:
      'Mencatat aktivitas dan hal-hal penting yang dilakukan setiap hari.',
    ),
  ].obs;

  // Menghitung jumlah seluruh catatan.
  int get totalItems => items.length;

}
