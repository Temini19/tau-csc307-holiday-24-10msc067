import '../models/note.dart';

List<Note> searchNotes(List<Note> notes, String query) {
  final text = query.trim().toLowerCase();
  return notes
      .where(
        (note) =>
            note.title.toLowerCase().contains(text) ||
            note.body.toLowerCase().contains(text),
      )
      .toList()
    ..sort((a, b) {
      if (a.isPinned != b.isPinned) return a.isPinned ? -1 : 1;
      return b.updatedAt.compareTo(a.updatedAt);
    });
}
