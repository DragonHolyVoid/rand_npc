import 'package:drift/drift.dart';

class Inventory extends Table {
  TextColumn get id => text()();
  TextColumn get characterId => text()();
  TextColumn get itemSlug => text()();
  TextColumn get itemName => text()();
  TextColumn get itemType => text()();
  IntColumn get quantity => integer().withDefault( const Constant(1), )();
  BoolColumn get equipped => boolean().withDefault( const Constant(false), )();

  @override
  Set<Column> get primaryKey => { id, };
}