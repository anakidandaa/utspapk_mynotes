import 'package:flutter/material.dart';

class AddNotePage extends StatefulWidget {
  // Halaman Tambah Catatan (AddNotePage)
  const AddNotePage({super.key});

  @override
  State<AddNotePage> createState() => _AddNotePageState();
}

class _AddNotePageState extends State<AddNotePage> {
  // Field input
  final TextEditingController titleC = TextEditingController();
  final TextEditingController contentC = TextEditingController();
  // State untuk tanggal
  DateTime? selectedDate;

  @override
  void dispose() {
    // Wajib: Membersihkan controller saat widget dihapus dari tree
    titleC.dispose();
    contentC.dispose();
    super.dispose();
  }

  // Fungsi untuk menampilkan Date Picker
  Future<void> _selectDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );

    if (picked != null) {
      setState(() {
        selectedDate = picked;
      });
    }
  }

  // Fungsi untuk memproses penyimpanan
  void _saveNote() {
    // Validasi: tidak boleh kosong (Judul, Isi, Tanggal)
    if (titleC.text.isEmpty || contentC.text.isEmpty || selectedDate == null) {
      // Tampilkan SnackBar sebagai pesan peringatan
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Semua field wajib diisi!"),
        ),
      );
      return;
    }

    // Mengembalikan data ke HomePage
    Navigator.pop(context, {
      "title": titleC.text,
      "content": contentC.text,
      // PERBAIKAN KRITIS: Menggunakan toIso8601String()
      // Format ini (yyyy-MM-ddTHH:mm:ss...) memastikan data dapat diurutkan (sorted)
      "date": selectedDate!.toIso8601String(), 
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Tambah Catatan")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Field Judul
            TextField(
              controller: titleC,
              decoration: const InputDecoration(labelText: "Judul", border: OutlineInputBorder()),
            ),
            const SizedBox(height: 12),
            // Field Isi Catatan (multiline)
            TextField(
              controller: contentC,
              maxLines: 5,
              decoration: const InputDecoration(labelText: "Isi Catatan", border: OutlineInputBorder()),
            ),
            const SizedBox(height: 12),
            // Tombol Pilih Tanggal (Datetime)
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: Text(
                  selectedDate == null
                      ? "Pilih Tanggal"
                      : "Tanggal: ${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}",
                ),
                onPressed: () => _selectDate(context),
              ),
            ),
            const SizedBox(height: 20),
            // Tombol Simpan
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                onPressed: _saveNote,
                child: const Text("Simpan"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}