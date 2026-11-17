import 'package:sqflite/sqflite.dart';
import '../local_database.dart';
import '../tables/character_table.dart';
import '../../../character/models/character.dart';

class CharacterRepository {
  Future<Database> get _db async => await LocalDatabase.database;

  Future<int> createCharacter( Character character) async {
    final db = await _db;

    return await db.insert(
      CharactersTable.tableName,
      character.toMap()
    );
  }

  Future<List<Character>> getAllCharacters() async {
    final db = await _db;
    
    final results = await db.query(
      CharactersTable.tableName, orderBy: CharactersTable.name
    );

    return results.map((map) => Character.fromMap(map)).toList();
  }

  Future<Character?> getCharacterById(int id) async {
    final db = await _db;

    final results = await db.query(
      CharactersTable.tableName,
      where: 'id=?',
      whereArgs: [id],
      limit: 1,
    );

    if (results.isEmpty) return null;

    return Character.fromMap(results.first);
  }

  Future<void> updateCharacter(int id, Character character) async {
    final db = await _db;

    await db.update(
      CharactersTable.tableName,
      character.toMap(),
      where: 'id=?',
      whereArgs: [character.id]
    );
  }

  Future<void> deleteCharacter(int id) async {
    final db = await _db;

    print('Deleteing $id');

    await db.delete(
      CharactersTable.tableName,
      where: 'id=?',
      whereArgs: [id],
    );
  }

  Future<int> countCharacters() async {
    final db = await _db;

    final result = await db.rawQuery(
      '''
      SELECT COUNT(*) AS count
      FROM ${CharactersTable.tableName}
      '''
    );

    return result.first['count'] as int;
  }
}