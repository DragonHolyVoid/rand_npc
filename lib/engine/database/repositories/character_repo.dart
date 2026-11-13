import 'package:sqflite/sqflite.dart';
import '../local_database.dart';
import '../tables/character_table.dart';

class CharacterRepository {
  Future<Database> get _db async => await LocalDatabase.database;

  Future<int> createCharacter( Map<String,dynamic> character) async {
    final db = await _db;

    return await db.insert(
      CharactersTable.tableName,
      character
    );
  }

  Future<List<Map<String,dynamic>>> getAllCharacters() async {
    final db = await _db;

    return await db.query(
      CharactersTable.tableName,
      orderBy: 'name ASC'
    );
  }

  Future<Map<String,dynamic>?> getCharacterById(int id) async {
    final db = await _db;

    final results = await db.query(
      CharactersTable.tableName,
      where: 'id=?',
      whereArgs: [id],
      limit: 1,
    );

    if (results.isEmpty) return null;

    return results.first;
  }

  Future<void> updateCharacter(int id, Map<String,dynamic> character) async {
    final db = await _db;

    await db.update(
      CharactersTable.tableName,
      character,
      where: 'id=?',
      whereArgs: [id]
    );
  }

  Future<void> deleteCharacter(int id) async {
    final db = await _db;

    await db.delete(
      CharactersTable.tableName,
      where: 'id=?',
      whereArgs: [id],
    );
  }

  Future<int> countCharacter() async {
    final db = await _db;

    final result = await db.query(
      '''
      SELECT COUNT(*) AS count
      FROM ${CharactersTable.tableName}
      '''
    );

    return result.first['count'] as int;
  }
}