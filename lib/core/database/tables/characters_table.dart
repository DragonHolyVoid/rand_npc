import 'package:drift/drift.dart';

class Characters extends Table {
  TextColumn get id => text()();
  TextColumn get campaignId => text().nullable()();
  TextColumn get name => text()();
  TextColumn get race => text()();
  TextColumn get characterClass => text()();
  TextColumn get subclass => text().nullable()();
  TextColumn get background => text()();
  IntColumn get level => integer().withDefault( const Constant(1), )();
  IntColumn get currentHp => integer()();
  IntColumn get maxHp => integer()();

  // Ability Scores
  IntColumn get strength => integer()();
  IntColumn get dexterity => integer()();
  IntColumn get constitution => integer()();
  IntColumn get intelligence => integer()();
  IntColumn get wisdom => integer()();
  IntColumn get charisma => integer()();
  
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => { id, };
}