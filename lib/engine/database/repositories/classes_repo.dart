import 'dart:convert';

import 'package:sqflite/sqflite.dart';

import '../local_database.dart';
import '../tables/classes_table.dart';
import '../../api/open5e_api.dart';
import '../../../character/models/character_class.dart';

class ClassRepository {
  ClassRepository(this._api);

  final Open5EApi _api;

  Future<Database> get _db async => await LocalDatabase.database;

  Future<void> saveClass(Map<String,dynamic> dndClass) async {
    final db = await _db;

    await db.insert(ClassesTable.tableName, {
      ClassesTable.key: dndClass['key'],
      ClassesTable.name: dndClass['name'],
      ClassesTable.rawJson: jsonEncode(dndClass),
    },
    conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<void> saveClassList(List<dynamic> classList) async {
    print('Saving ${classList.length} classes');

    final db = await _db;

    final batch = db.batch();

    for (final dndClass in classList) { batch.insert(ClassesTable.tableName,
    {
      ClassesTable.key: dndClass['key'],
      ClassesTable.name: dndClass['name'],
      ClassesTable.rawJson: jsonEncode(dndClass),
    }, 
    conflictAlgorithm: ConflictAlgorithm.replace);}

    await batch.commit(noResult: true);
  }

  Future<List<CharacterClass>> getAllClasses() async {
    final db = await _db;

    final results = await db.query(ClassesTable.tableName, orderBy: ClassesTable.name);

    return results.map((map) => CharacterClass.fromMap(map)).toList();
  }

  Future<CharacterClass?> getClassByKey(String key) async {
    final db = await _db;

    final results = await db.query(ClassesTable.tableName,
      where: '${ClassesTable.key} = ?',
      whereArgs: [key], limit: 1);

    if (results.isEmpty) return null;

    return CharacterClass.fromMap(results.first);
  }

  Future<int> countClasses() async {
    final db = await _db;

    final result = await db.rawQuery(
      ''' SELECT COUNT(*) AS count
      FROM ${ClassesTable.tableName}'''
    );

    return result.first['count'] as int;
  }

  Future<void> clearClasses() async {
    final db = await _db;

    await db.delete(ClassesTable.tableName);
  }

  Future<void> syncClasses() async {
    final response = await _api.getClasses();

    print('Reponse Keys: ${response.keys}');
    print('Results Count: ${response['results'].length}');

    await saveClassList(response['results']);
  }

}