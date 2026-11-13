import 'package:sqflite/sqflite.dart';

class ClassesTable {
  static const String tableName = 'classes';
  static const String id = 'id';
  static const String key = 'key';
  static const String name = 'name';
  static const String rawJson = 'raw_json';

  static Future<void> create(Database db) async {
    await db.execute('''
  CREATE TABLE classes(
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  key TEXT NOT NULL UNIQUE,
  name TEXT NOT NULL,
  raw_json TEXT NOT NULL)
  ''');
  }
}