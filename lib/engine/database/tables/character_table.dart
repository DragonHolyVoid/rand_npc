import 'package:sqflite/sqflite.dart';

class CharactersTable {
  static const String tableName = 'characters';
  static const String id = 'id';
  static const String name = 'name';
  static const String speciesKey = 'species_key';
  static const String classKey = 'class_key';
  static const String level = 'level';
  static const String strength = 'strength';
  static const String dexterity = 'dexterity';
  static const String constitution = 'constitution';
  static const String intelligence = 'intelligence';
  static const String wisdom = 'wisdom';
  static const String charisma = 'charisma';
  static const String currentHp = 'current_hp';
  static const String maxHp = 'max_hp';
  static const String backstory = 'backstory';
  static const String createdAt = 'created_at';
  static const String updatedAt = 'updated_at';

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