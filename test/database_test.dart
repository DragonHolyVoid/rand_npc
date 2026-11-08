import 'package:flutter_test/flutter_test.dart';
import 'package:rand_npc/engine/database/local_database.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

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

  

  test('Insert species', () async {
    final db = await LocalDatabase.database;

    await db.insert('species', {
      'key': 'human',
      'name': 'Human',
      'description': 'Versatile and ambitous'
    });

    final results = await db.query('species');

    expect(results.length, 1);
    expect(results.first['name'], 'Human');
    expect(results.first['key'], 'human');
  });
  
}