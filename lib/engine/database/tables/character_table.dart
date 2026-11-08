import 'package:sqflite/sqflite.dart';

class CharactersTable {
  static const String tableName = 'characters';

  static Future<void> create(Database db) async {
    await db.execute('''
      CREATE TABLE characters(
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      name TEXT NOT NULL,
      species_key TEXT NOT NULL,
      class_key TEXT NOT NULL,
      level INTEGER NOT NULL DEFAULT 1,
      strength INTEGER NOT NULL,
      dexterity INTEGER NOT NULL,
      constitution INTEGER NOT NULL,
      intelligence INTEGER NOT NULL,
      wisdom INTEGER NOT NULL,
      charisma INTEGER NOT NULL,
      current_hp INTEGER,
      max_hp INTEGER,
      backstory TEXT,
      created_at TEXT,
      updated_at TEXT)
      ''');
  }
}