import 'dart:async';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';
import '../models/note.dart';

class DBHelper {
  static const _dbName = 'app.db';
  static const _dbVersion = 1;
  static Database? _db;
  static const notesTable = 'notes';

  // Метод для открытия/получения соединения с БД
  static Future<Database> _open() async {
    if (_db != null) return _db!;

    // Получаем путь к папке документов приложения
    final docs = await getApplicationDocumentsDirectory();
    final dbPath = p.join(docs.path, _dbName);

    // Открываем БД
    _db = await openDatabase(
      dbPath,
      version: _dbVersion,
      onCreate: (db, version) async {
        // Создаём таблицу при первом запуске
        await db.execute('''
          CREATE TABLE $notesTable(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            title TEXT NOT NULL,
            body TEXT NOT NULL,
            created_at INTEGER NOT NULL,
            updated_at INTEGER NOT NULL
          );
        ''');
        // Создаём индекс для быстрой сортировки по дате создания
        await db.execute(
          'CREATE INDEX idx_notes_created_at ON $notesTable(created_at DESC);',
        );
      },
      onUpgrade: (db, oldV, newV) async {
        // Пример миграции:
        // if (oldV < 2) {
        //   await db.execute('ALTER TABLE $notesTable ADD COLUMN is_favorite INTEGER NOT NULL DEFAULT 0;');
        // }
      },
    );

    return _db!;
  }

  // CREATE - Создание новой заметки
  static Future<int> insertNote(Note note) async {
    final db = await _open();
    return db.insert(
      notesTable,
      note.toMap(),
      conflictAlgorithm: ConflictAlgorithm.abort,
    );
  }

  // READ ALL - Получение всех заметок
  static Future<List<Note>> fetchNotes() async {
    final db = await _open();
    final rows = await db.query(
      notesTable,
      orderBy: 'created_at DESC',
    );
    return rows.map((m) => Note.fromMap(m)).toList();
  }

  // UPDATE - Обновление заметки
  static Future<int> updateNote(Note note) async {
    final db = await _open();
    return db.update(
      notesTable,
      note.toMap(),
      where: 'id = ?',
      whereArgs: [note.id],
      conflictAlgorithm: ConflictAlgorithm.abort,
    );
  }

  // DELETE - Удаление заметки
  static Future<int> deleteNote(int id) async {
    final db = await _open();
    return db.delete(
      notesTable,
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}