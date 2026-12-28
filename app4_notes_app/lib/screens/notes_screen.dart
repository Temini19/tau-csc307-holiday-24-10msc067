import 'package:material_ui/material_ui.dart';

import '../models/note.dart';
import '../services/note_storage.dart';
import '../utils/formatters.dart';
import 'edit_note_screen.dart';

class NotesScreen extends StatefulWidget {
  const NotesScreen({super.key});

  @override
  State<NotesScreen> createState() => _NotesScreenState();
}

class _NotesScreenState extends State<NotesScreen> {
  final _storage = NoteStorage();
  List<Note> _notes = [];
  bool _isLoading = true;
  bool _loadFailed = false;

  @override
  void initState() {
    super.initState();
    _loadNotes();
  }

  Future<void> _loadNotes() async {
    try {
      final notes = await _storage.load();
      if (!mounted) return;
      setState(() {
        _notes = notes;
        _isLoading = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _loadFailed = true;
        _isLoading = false;
      });
    }
  }

  Future<void> _updateNotes(List<Note> notes) async {
    setState(() => _notes = notes);
    try {
      await _storage.save(notes);
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not save your changes')),
      );
    }
  }

  Future<void> _addNote() async {
    final result = await Navigator.push<Note>(
      context,
      MaterialPageRoute(builder: (_) => const EditNoteScreen()),
    );
    if (result == null || !mounted) return;
    await _updateNotes([..._notes, result]);
  }

  @override
  Widget build(BuildContext context) {
    final canEdit = !_isLoading && !_loadFailed;
    return Scaffold(
      appBar: AppBar(title: const Text('Notes & Tasks')),
      floatingActionButton: canEdit
          ? FloatingActionButton(
        onPressed: _addNote,
        tooltip: 'New note',
        child: const Icon(Icons.add),
      )
          : null,
      body: SafeArea(child: _buildList()),
    );
  }

  Widget _buildList() {
    if (_isLoading) return const Center(child: CircularProgressIndicator());
    if (_loadFailed) return _message('Your saved notes could not be read.');
    if (_notes.isEmpty) return _message('No notes yet. Tap + to write one.');

    return ListView.builder(
      itemCount: _notes.length,
      itemBuilder: (context, index) {
        final note = _notes[index];
        return ListTile(
          title: Text(note.title),
          subtitle: Text(formatTimestamp(note.updatedAt)),
        );
      },
    );
  }

  Widget _message(String text) => Center(
    child: SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Text(text, textAlign: TextAlign.center),
    ),
  );
}