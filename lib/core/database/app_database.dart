import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';

import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'tables/campaigns_table.dart';
import 'tables/characters_table.dart';
import 'tables/notes_table.dart';
import 'tables/inventory_table.dart';

import 'tables/races_table.dart';
import 'tables/classes_table.dart';
import 'tables/spells_table.dart';

import 'tables/weapons_table.dart';
import 'tables/armor_table.dart';
import 'tables/equipment_table.dart';
import 'tables/magic_item_table.dart';
import 'tables/backgrounds_table.dart';

import 'tables/character_features_table.dart';
import 'tables/character_spells_table.dart';
import 'tables/character_feats_table.dart';

part 'app_database.g.dart';

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dir = await getApplicationDocumentsDirectory();

    final file = File( p.join(dir.path, 'dnd_companion.db'),);

    return NativeDatabase(file);
  });
}

@DriftDatabase(
  tables: [
    Campaigns,
    Characters,
    Notes,
    Inventory,
    Races,
    Classes,
    Spells,
    Weapons,
    Armor,
    Equipment,
    MagicItems,
    Backgrounds,
    CharacterFeatures,
    CharacterSpells,
    CharacterFeats
  ],
  
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;
}