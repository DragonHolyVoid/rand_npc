import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'package:rand_npc/engine/database/local_database.dart';
import 'package:rand_npc/engine/database/repositories/species_repo.dart';
import 'package:rand_npc/engine/database/repositories/classes_repo.dart';

import 'package:rand_npc/engine/api/api_client.dart';
import 'package:rand_npc/engine/api/open5e_api.dart';
import 'package:rand_npc/engine/api/endpoints.dart';

void main() {
  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  });

  test('Database opens successfully', () async {
    final db = await LocalDatabase.database;
    expect(db.isOpen, true);

    final columns = await db.rawQuery('PRAGMA table_info(species)');

    print (columns);
  });

  test('Tables Exist', () async {
    final db = await LocalDatabase.database;

    final tables = await db.rawQuery('''
      SELECT name
      FROM sqlite_master
      WHERE type='table'
      ''');
    
    print(tables);

    expect(tables.any((table) => table['name'] == 'species'), true);

    expect(tables.any((table) => table['name'] == 'classes'), true);

    expect(tables.any((table) => table['name'] == 'characters'), true);
  });

  test('Species table schema', () async {
    final db = await LocalDatabase.database;

    final columns = await db.rawQuery('PRAGMA table_info(species)');

    print(columns);

    expect(columns.any((column) => column['name'] == 'key'), true);

    expect(columns.any((column) => column['name'] == 'name'), true);

    expect(columns.any((column) => column['name'] == 'raw_json'), true);
  });

  test('Character table schema', () async {
    final db = await LocalDatabase.database;

    final columns = await db.rawQuery('PRAGMA table_into(characters)');

    expect(columns.any((column) => column['name'] == 'name'), true);

    expect(columns.any((column) => column['name'] == 'species_key'), true);

    expect(columns.any((column) => column['name'] == 'class_key'), true);
  });

  test('Insert species directly', () async {
    final db = await LocalDatabase.database;

    await db.delete('species');

    await db.insert('species', {
      'key': 'human',
      'name': 'Human',
      'description': 'Test',
      'raw_json': '{}'
    });

    final results = await db.query('species');

    expect(results.length, 1);
    expect(results.first['key'], 'human');
  });

  test('Repository saves species', () async {
    final api = Open5EApi(ApiClient(baseUrl: Open5EEndpoints.baseUrl));

    final repo = SpeciesRepository(api);

    await repo.clearSpecies();

    await repo.saveSpecies({
      'key': 'human',
      'name': 'Human',
      'description': 'Test',
      'raw_json': '{}'
    });

    final results = await repo.getAllSpecies();

    expect(results.length, 1);
  });

  test('Download and Store Species', () async {
    final api = Open5EApi(ApiClient(baseUrl: Open5EEndpoints.baseUrl));

    final repo = SpeciesRepository(api);

    final response = await api.getSpecies();

    final firstSpecies = response['results'][0];

    await repo.saveSpecies(firstSpecies);

    final saved = await repo.getAllSpecies();

    expect(saved.isNotEmpty, true);
  });
  
  test('Download and Store Classes', () async {
    final api = Open5EApi(ApiClient(baseUrl: Open5EEndpoints.baseUrl));

    final repository = ClassRepository(api);

    await repository.clearClasses();

    await repository.syncClasses();

    final count = await repository.countClasses();

    expect(count > 0, true);
  });
}