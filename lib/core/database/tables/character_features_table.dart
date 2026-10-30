import 'package:drift/drift.dart';

class CharacterFeatures extends Table {
  TextColumn get id => text()();
  TextColumn get characterId => text()();
  TextColumn get featureName => text()();
  TextColumn get description => text()();
  IntColumn get unlockedLevel => integer()();

  @override
  Set<Column> get primaryKey => { id, };
}