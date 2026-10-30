import 'package:drift/drift.dart';

class MagicItems extends Table {
  TextColumn get slug => text()();
  TextColumn get name => text()();
  TextColumn get rarity => text().nullable()();
  TextColumn get description => text()();

  @override
  Set<Column> get primaryKey => { slug, };
}