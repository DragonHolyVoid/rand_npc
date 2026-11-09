import 'dart:convert';

import 'package:sqflite/sqflite.dart';

import '../local_database.dart';
import '../tables/classes_table.dart';
import '../../api/open5e_api.dart';

class ClassRepository {
  ClassRepository(this._api);

  final Open5EApi _api;

  Future<Database> get _db async => await LocalDatabase.database;

  Future<void> saveClass(Map<String,dynamic> dndClass) async {
    final db = await _db;

    await db.insert(ClassesTable.tableName, {
      ClassesTable.key: dndClass['key'],
      ClassesTable.name: dndClass['name'],
      ClassesTable.hitdie: dndClass['hit_die'],
      ClassesTable.description: dndClass['description'],
      ClassesTable.rawJson: jsonEncode(dndClass),
    },
    conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<void> saveClassList(List<dynamic> classList) async {
    final db = await _db;

    final batch = db.batch();

    for (final dndClass in classList) { batch.insert(ClassesTable.tableName,
    {
      ClassesTable.key: dndClass['key'],
      ClassesTable.name: dndClass['name'],
      ClassesTable.hitdie: dndClass['hit_die'],
      ClassesTable.description: dndClass['description'],
      ClassesTable.rawJson: jsonEncode(dndClass),
    }, 
    conflictAlgorithm: ConflictAlgorithm.replace);}
  }

  Future<List<Map<String,dynamic>>> getAllClasses() async {
    final db = await _db;

    return await db.query(ClassesTable.tableName, orderBy: ClassesTable.name);
  }

  Future<Map<String,dynamic>?> getClassByKey(String key) async {
    final db = await _db;

    final results = await db.query(ClassesTable.tableName,
      where: '${ClassesTable.key} = ?',
      whereArgs: [key], limit: 1);

    if (results.isEmpty) return null;

    return results.first;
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

    await saveClassList(response['results']);
  }

  
}