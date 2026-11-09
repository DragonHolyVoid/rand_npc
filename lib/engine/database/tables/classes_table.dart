import 'package:sqflite/sqflite.dart';

class ClassesTable {
  static const String tableName = 'classes';
  static const String id = 'id';
  static const String key = 'key';
  static const String name = 'name';
  static const String hitdie = 'hit_die';
  static const String description = 'description';
  static const String sourceKey = 'source_key';
  static const String sourceTitle = 'source_title';
  static const String rawJson = 'raw_json';

  static Future<void> create(Database db) async {
    await db.execute('''
  CREATE TABLE classes(
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  key TEXT NOT NULL UNIQUE,
  name TEXT NOT NULL,
  hit_die TEXT,
  description TEXT,
  raw_json TEXT NOT NULL)
  ''');
  }
}