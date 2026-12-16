import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import '../models/quote.dart';

class FavouritesDatabase {
  FavouritesDatabase._();
  static final FavouritesDatabase instance = FavouritesDatabase._();

  static const _dbName = 'quotes_reader.db';
  static const _table = 'favourites';
  Database? _db;

  Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await _open();
    return _db!;
  }

  Future<Database> _open() async {
    final path = join(await getDatabasesPath(), _dbName);
    return openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE $_table (
            id TEXT PRIMARY KEY,
            content TEXT NOT NULL,
            author TEXT NOT NULL,
            tags TEXT NOT NULL
          )
        ''');
      },
    );
  }

  Future<List<Quote>> getAll() async {
    final db = await database;
    final rows = await db.query(_table, orderBy: 'author ASC');
    return rows.map(Quote.fromMap).toList();
  }

  Future<bool> isFavourite(String id) async {
    final db = await database;
    final rows = await db.query(_table, where: 'id = ?', whereArgs: [id]);
    return rows.isNotEmpty;
  }

  Future<void> add(Quote quote) async {
    final db = await database;
    await db.insert(
      _table,
      quote.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<void> remove(String id) async {
    final db = await database;
    await db.delete(_table, where: 'id = ?', whereArgs: [id]);
  }

  Future<void> clear() async {
    final db = await database;
    await db.delete(_table);
  }
}
