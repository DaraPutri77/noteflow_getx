class NoteItem {
  final String name;
  final String description;

  const NoteItem({
    required this.name,
    required this.description,
  });

  // Mengubah data catatan menjadi Map
  // untuk dikirim ke halaman Detail Item.
  Map<String, String> toArguments() {
    return {
      'name': name,
      'description': description,
    };
  }
}
