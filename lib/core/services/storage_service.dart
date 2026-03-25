import 'package:hive/hive.dart';
import '../models/note.dart';

class StorageService {
  static const String _boxName = 'notes';

  Future<Box<Note>> get _box async => Hive.box<Note>(_boxName);

  static Future<void> init() async {
    Hive.registerAdapter(NoteAdapter());
    await Hive.openBox<Note>(_boxName);
  }

  Future<List<Note>> getAllNotes() async {
    final box = await _box;
    final notes = box.values.toList();
    notes.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return notes;
  }

  Future<void> saveNote(Note note) async {
    final box = await _box;
    await box.put(note.id, note);
  }

  Future<void> deleteNote(String id) async {
    final box = await _box;
    await box.delete(id);
  }

  Future<Note?> getNote(String id) async {
    final box = await _box;
    return box.get(id);
  }
}
