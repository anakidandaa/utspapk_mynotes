import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import 'add_note_page.dart';
import 'detail_note_page.dart';

class HomePage extends StatefulWidget {
  final bool isDark;
  final Function(bool) onThemeChange;

  const HomePage({super.key, required this.isDark, required this.onThemeChange});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List notes = [];

  @override
  void initState() {
    super.initState();
    loadNotes();
  }

  void loadNotes() async {
    final prefs = await SharedPreferences.getInstance();
    String? data = prefs.getString("notes");

    if (data != null) {
      setState(() {
        notes = jsonDecode(data);
        notes.sort((a, b) => b["date"].compareTo(a["date"]));
      });
    }
  }

  void saveNotes() async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString("notes", jsonEncode(notes));
  }
  
  String _formatDate(String isoString) {
    try {
      final date = DateTime.parse(isoString);
      return "${date.day}/${date.month}/${date.year}";
    } catch (e) {
      return isoString;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("MyNotes+"),
        actions: [
          Switch(
            value: widget.isDark,
            onChanged: (value) => widget.onThemeChange(value),
          )
        ],
      ),
      body: notes.isEmpty
          ? const Center(child: Text("Belum ada catatan"))
          : ListView.builder(
              itemCount: notes.length,
              itemBuilder: (context, index) {
                final formattedDate = _formatDate(notes[index]["date"]); 
                
                return ListTile(
                  title: Text(notes[index]["title"]),
                  subtitle: Text(formattedDate),
                  onTap: () async {
                    final result = await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            DetailNotePage(note: notes[index], index: index),
                      ),
                    );

                    if (result != null) {
                      if (result is Map && result["delete"] == true) {
                        int indexToDelete = result["index"];
                        setState(() {
                          notes.removeAt(indexToDelete);
                          notes.sort((a, b) => b["date"].compareTo(a["date"]));
                        });
                        saveNotes();
                      } else if (result is Map) {
                        setState(() {
                          notes[index] = result;
                          notes.sort((a, b) => b["date"].compareTo(a["date"]));
                        });
                        saveNotes();
                      }
                    }
                  },
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () async {
          final newNote = await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => AddNotePage()),
          );

          if (newNote != null) {
            setState(() {
              notes.add(newNote);
              notes.sort((a, b) => b["date"].compareTo(a["date"]));
            });
            saveNotes();
          }
        },
      ),
    );
  }
}