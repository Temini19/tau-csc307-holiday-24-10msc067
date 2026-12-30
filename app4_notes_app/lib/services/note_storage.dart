import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/note.dart';

class NoteStorage {
  static const _key = 'notes';

  Future<List<Note>> load() async {
    final prefs = await SharedPreferences.getInstance();
    final text = prefs.getString(_key);
    if (text == null) return [];
    final items = jsonDecode(text) as List<dynamic>;
    return items
        .map((item) => Note.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<void> save(List<Note> notes) async {
    final prefs = await SharedPreferences.getInstance();
    final text = jsonEncode(notes.map((note) => note.toJson()).toList());
    final saved = await prefs.setString(_key, text);
    if (!saved) throw Exception('Could not save notes');
  }
}
