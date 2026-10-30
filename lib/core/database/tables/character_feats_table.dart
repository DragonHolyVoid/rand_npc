import 'package:drift/drift.dart';

class CharacterFeats extends Table {
  TextColumn get id => text()();
  TextColumn get characterId => text()();
  TextColumn get featSlug => text()();
  TextColumn get featName => text()();
  TextColumn get description => text()();

  @override
  Set<Column> get primaryKey => { id, };
}