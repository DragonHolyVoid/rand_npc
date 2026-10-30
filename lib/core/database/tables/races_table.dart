import 'package:drift/drift.dart';

class Races extends Table {
  TextColumn get slug => text()();
  TextColumn get name => text()();
  TextColumn get description => text()();
  TextColumn get sourceSlug => text().nullable()();

  @override
  Set<Column> get primaryKey => { slug, };
}