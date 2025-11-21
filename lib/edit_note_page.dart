import 'package:flutter/material.dart';

class EditNotePage extends StatefulWidget {
  final Map note;
  final int index;
  
  const EditNotePage({super.key, required this.note, required this.index});

  @override
  State<EditNotePage> createState() => _EditNotePageState();
}

class _EditNotePageState extends State<EditNotePage> {
  late TextEditingController titleC;
  late TextEditingController contentC;
  late DateTime selectedDate;

  @override
  void initState() {
    super.initState();
    titleC = TextEditingController(text: widget.note["title"]);
    contentC = TextEditingController(text: widget.note["content"]);
    selectedDate = DateTime.parse(widget.note["date"]); 
  }
  
  @override
  void dispose() {
    titleC.dispose();
    contentC.dispose();
    super.dispose();
  }

  Future<void> _selectDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );

    if (picked != null) {
      setState(() {
        selectedDate = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Edit Catatan")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: titleC,
              decoration: const InputDecoration(labelText: "Judul"),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: contentC,
              maxLines: 5,
              decoration: const InputDecoration(labelText: "Isi Catatan"),
            ),
            const SizedBox(height: 12),
            
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                child: Text(
                  "Tanggal: ${selectedDate.day}/${selectedDate.month}/${selectedDate.year}",
                ),
                onPressed: () => _selectDate(context),
              ),
            ),
            const SizedBox(height: 20),
            
            ElevatedButton(
              child: const Text("Update"),
              onPressed: () {
                if (titleC.text.isEmpty || contentC.text.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Semua field wajib diisi!")),
                  );
                  return;
                }
                
                Navigator.pop(context, {
                  "title": titleC.text,
                  "content": contentC.text,
                  "date": selectedDate.toIso8601String(), 
                });
              },
            )
          ],
        ),
      ),
    );
  }
}