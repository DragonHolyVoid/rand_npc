import 'package:drift/drift.dart';

class Backgrounds extends Table {
  TextColumn get slug => text()();
  TextColumn get name => text()();
  TextColumn get description => text()();

  @override
  Set<Column> get primaryKey => { slug, };
      
}