import 'package:sqflite/sqflite.dart';

class SpeciesTable {
  static const String tableName = 'species';

  static Future<void> create(Database db) async {
    await db.execute('''
      CREATE TABLE species(
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      key TEXT NOT NULL UNIQUE,
      name TEXT NOT NULL,
      size TEXT,
      speed INTEGER,
      description TEXT,
      raw_json TEXT NOT NULL)
      ''');
  }
}