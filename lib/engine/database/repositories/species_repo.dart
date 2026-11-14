import 'dart:convert';
import 'package:sqflite/sqflite.dart';

import '../local_database.dart';
import '../tables/species_table.dart';
import '../../../character/models/species.dart';

import '../../api/open5e_api.dart';

class SpeciesRepository {

  SpeciesRepository(this._api);

  final Open5EApi _api;

  Future<Database> get _db async => await LocalDatabase.database;

  Future<void> saveSpecies(Map<String,dynamic> species) async {
    final db = await _db;

    await db.insert(SpeciesTable.tableName, {
      SpeciesTable.key: species['key'],
      SpeciesTable.name: species['name'],
      SpeciesTable.size: species['size'],
      SpeciesTable.speed: species['speed'],
      SpeciesTable.description: species['description'],
      SpeciesTable.rawJson: jsonEncode(species),
    }, conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<void> saveSpeciesList(List<dynamic> speciesList) async {
    final db = await _db;

    final batch = db.batch();

    for (final species in speciesList) {
      batch.insert(SpeciesTable.tableName, {
        SpeciesTable.key: species['key'],
        SpeciesTable.name: species['name'],
        SpeciesTable.size: species['size'],
        SpeciesTable.speed: species['speed'],
        SpeciesTable.description: species['description'],
        SpeciesTable.rawJson: jsonEncode(species),
      }, conflictAlgorithm: ConflictAlgorithm.replace);
    }

    await batch.commit(noResult: true);
  }

  Future<List<Species>> getAllSpecies() async {
    final db = await _db;

    final results = await db.query(SpeciesTable.tableName);

    return results.map((species) => Species.fromMap(species)).toList();
  }

  Future<Species?> getSpeciesByKey(String key) async {
    final db = await _db;

    final results = await db.query(SpeciesTable.tableName,
      where: '${SpeciesTable.key} = ?',
      whereArgs: [key],
      limit: 1);

    if (results.isEmpty) return null;

    return Species.fromMap(results.first);
  }

  Future<int> countSpecies() async {
    final db = await _db;

    final result = await db.rawQuery(
      ''' SELECT COUNT(*) AS count
      FROM ${SpeciesTable.tableName}'''
    );

    return result.first['count'] as int;
  }

  Future<void> clearSpecies() async {
    final db = await _db;

    await db.delete(SpeciesTable.tableName);
  }

  Future<void> syncSpecies() async {
    final response = await _api.getSpecies();

    await saveSpeciesList(response['results']);
  }
}