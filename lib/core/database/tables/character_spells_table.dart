import 'package:drift/drift.dart';

class CharacterSpells extends Table {
  TextColumn get id => text()();
  TextColumn get characterId => text()();
  TextColumn get spellSlug => text()();
  TextColumn get spellName => text()();
  IntColumn get spellLevel => integer()();
  BoolColumn get prepared => boolean().withDefault( const Constant(false), )();

  @override
  Set<Column> get primaryKey => { id, };
}