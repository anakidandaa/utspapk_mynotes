import 'package:flutter/material.dart';
import 'edit_note_page.dart';

class DetailNotePage extends StatelessWidget {
  final Map note;
  final int index;

  const DetailNotePage({super.key, required this.note, required this.index});

  void _navigateToEdit(BuildContext context) async {
    final updatedNote = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => EditNotePage(note: note, index: index),
      ),
    );

    if (updatedNote != null) {
      Navigator.pop(context, updatedNote);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Detail Catatan"),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete),
            onPressed: () {
              showDialog<bool>(
                context: context,
                builder: (_) => AlertDialog(
                  title: const Text("Konfirmasi"),
                  content: const Text("Apakah Anda yakin ingin menghapus catatan ini?"),
                  actions: [
                    TextButton(
                      child: const Text("Batal"),
                      onPressed: () => Navigator.pop(context, false),
                    ),
                    TextButton(
                      child: const Text("Hapus"),
                      onPressed: () => Navigator.pop(context, true),
                    ),
                  ],
                ),
              ).then((shouldDelete) {
                if (shouldDelete == true) {
                  Navigator.pop(context, {"delete": true, "index": index}); 
                }
              });
            },
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              note["title"],
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              "Tanggal: ${note["date"].split('T').first}", 
              style: const TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 16),
            Text(
              note["content"],
              style: const TextStyle(fontSize: 18),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.edit),
        onPressed: () => _navigateToEdit(context),
      ),
    );
  }
}