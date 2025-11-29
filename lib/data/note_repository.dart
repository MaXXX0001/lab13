import 'package:sqflite/sqflite.dart';
import 'app_database.dart';

class NoteRepository {
  Future<int> addNote(String text, String createdAt) async {
    final db = await AppDatabase.database;
    return db.insert('notes', {
      'text': text,
      'created_at': createdAt,
    });
  }

  Future<List<Map<String, Object?>>> getAllNotes() async {
    final db = await AppDatabase.database;
    return db.query(
      'notes',
      orderBy: 'id DESC', // LIFO: остання зверху
    );
  }
}
