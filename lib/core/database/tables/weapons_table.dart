import 'package:drift/drift.dart';

class Weapons extends Table {
  TextColumn get slug => text()();
  TextColumn get name => text()();
  TextColumn get damageDice => text()();
  TextColumn get damageType => text()();
  TextColumn get description => text()();

  @override
  Set<Column> get primaryKey => { slug, };
}