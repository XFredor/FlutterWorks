import 'package:homework10/data/models/note_model.dart';
import 'package:sqflite/sqflite.dart';

class NoteDatabase {
  Database? _db;

  Future<Database> _getDb() async {
    return _db ??= await openDatabase(
      'notes.db',
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE notes(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            title TEXT NOT NULL,
            description TEXT NOT NULL
          )
        ''');
      },
    );
  }

  Future<List<NoteModel>> getNotes() async {
    final db = await _getDb();
    final notes = await db.query('notes', orderBy: 'id DESC');
    return notes.map((note) => NoteModel.fromJson(note)).toList();
  }

  Future<void> addNote(NoteModel note) async {
    final db = await _getDb();
    await db.insert('notes', note.toJson());
  }

  Future<void> updateNote(NoteModel note) async {
    final db = await _getDb();
    await db.update(
      'notes',
      note.toJson(),
      where: 'id = ?',
      whereArgs: [note.id],
    );
  }

  Future<void> deleteNote(int id) async {
    final db = await _getDb();
    await db.delete('notes', where: 'id = ?', whereArgs: [id]);
  }
}
