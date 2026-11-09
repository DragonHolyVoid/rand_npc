import 'package:sqflite/sqflite.dart';

class SpeciesTable {
  static const String tableName = 'species';

  static const String key = 'key';
  static const String name = 'name';
  static const String size = 'size';
  static const String speed = 'speed';
  static const String description = 'description';
  static const String rawJson = 'raw_json';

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