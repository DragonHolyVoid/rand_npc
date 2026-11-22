import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import 'tables/classes_table.dart';
import 'tables/species_table.dart';
import 'tables/character_table.dart';

class LocalDatabase {
  static Database? _database;

  static Future<Database> get database async {
    _database ??= await _initialize();

    return _database!;
  }

  static Future<Database> _initialize() async {
    final dbPath = await getDatabasesPath();

    final path = join(dbPath, 'rand_npc.db');
    print(dbPath);
    print(path);

    return await openDatabase(path, version: 1, onCreate: _onCreate, onUpgrade: _onUpgrade);
  }

  static Future<void> _onCreate( Database db, int version) async {
    await SpeciesTable.create(db);
    await ClassesTable.create(db);
    await CharactersTable.create(db);
  }

  static Future<void> _onUpgrade( Database db, int oldVersion, int newVersion) async {

  }
}