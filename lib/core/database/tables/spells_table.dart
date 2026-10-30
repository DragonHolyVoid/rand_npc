import 'package:drift/drift.dart';

class Spells extends Table {
  TextColumn get slug => text()();
  TextColumn get name => text()();
  IntColumn get level => integer()();
  TextColumn get school => text()();
  TextColumn get description => text()();

  @override
  Set<Column> get primaryKey => { slug, };
}