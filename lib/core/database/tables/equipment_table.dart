import 'package:drift/drift.dart';

class Equipment extends Table {
  TextColumn get slug => text()();
  TextColumn get name => text()();
  TextColumn get category => text()();
  TextColumn get description => text()();

  @override
  Set<Column> get primaryKey => { slug, };
}