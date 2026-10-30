import 'package:drift/drift.dart';

class Armor extends Table {
  TextColumn get slug => text()();
  TextColumn get name => text()();
  IntColumn get armorClass => integer()();
  TextColumn get description => text()();

  @override
  Set<Column> get primaryKey => { slug, };
}