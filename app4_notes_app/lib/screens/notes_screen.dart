import 'package:material_ui/material_ui.dart';

import '../models/note.dart';
import '../services/note_storage.dart';
import '../utils/note_search.dart';
import '../widgets/note_card.dart';
import 'edit_note_screen.dart';

class NotesScreen extends StatefulWidget {
  const NotesScreen({super.key});

  @override
  State<NotesScreen> createState() => _NotesScreenState();
}

class _NotesScreenState extends State<NotesScreen> {
  final _storage = NoteStorage();
  final _searchController = TextEditingController();
  List<Note> _notes = [];
  bool _isLoading = true;
  bool _loadFailed = false;

  @override
  void initState() {
    super.initState();
    _loadNotes();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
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

  void _replace(Note updated) {
    _updateNotes([
      for (final note in _notes) note.id == updated.id ? updated : note,
    ]);
  }

  Future<void> _openEditor([Note? existing]) async {
    final result = await Navigator.push<Note>(
      context,
      MaterialPageRoute(builder: (_) => EditNoteScreen(note: existing)),
    );
    if (result == null || !mounted) return;
    if (existing == null) {
      await _updateNotes([..._notes, result]);
    } else {
      _replace(result);
    }
  }

  Future<void> _confirmDelete(Note note) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete note?'),
        content: Text('"${note.title}" will be removed permanently.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    await _updateNotes(_notes.where((item) => item.id != note.id).toList());
  }

  @override
  Widget build(BuildContext context) {
    final canEdit = !_isLoading && !_loadFailed;
    return Scaffold(
      appBar: AppBar(title: const Text('Notes & Tasks')),
      floatingActionButton: canEdit
          ? FloatingActionButton(
              onPressed: _openEditor,
              tooltip: 'New note',
              child: const Icon(Icons.add),
            )
          : null,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: TextField(
                    controller: _searchController,
                    decoration: const InputDecoration(
                      hintText: 'Search title or content',
                      prefixIcon: Icon(Icons.search),
                      border: OutlineInputBorder(),
                    ),
                    onChanged: (_) => setState(() {}),
                  ),
                ),
                Expanded(child: _buildList()),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildList() {
    if (_isLoading) return const Center(child: CircularProgressIndicator());
    if (_loadFailed) return _message('Your saved notes could not be read.');
    if (_notes.isEmpty) return _message('No notes yet. Tap + to write one.');

    final visible = searchNotes(_notes, _searchController.text);
    if (visible.isEmpty) return _message('No notes match your search.');

    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 88),
      itemCount: visible.length,
      itemBuilder: (context, index) {
        final note = visible[index];
        return NoteCard(
          key: ValueKey(note.id),
          note: note,
          onTap: () => _openEditor(note),
          onToggleDone: () => _replace(note.copyWith(isDone: !note.isDone)),
          onTogglePin: () => _replace(note.copyWith(isPinned: !note.isPinned)),
          onDelete: () => _confirmDelete(note),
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
