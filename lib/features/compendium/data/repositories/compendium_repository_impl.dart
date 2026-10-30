import 'package:drift/drift.dart';
import '../../../../core/database/app_database.dart';

import '../datasources/open5e_remote_datasources.dart';

import '../../domain/repositories/compendium_repository.dart';

import '../models/race_model.dart';
import '../models/class_model.dart';
import '../models/spell_model.dart';
import '../models/background_model.dart';

class CompendiumRepositoryImpl implements CompendiumRepository {
  final Open5eRemoteDatasource remoteDatasource;

  final AppDatabase database;

  CompendiumRepositoryImpl({
    required this.remoteDatasource,
    required this.database,
  });

  @override
  Future<void> syncRaces() async {
    final races = await remoteDatasource.getRaces();

    for (final race in races) {
      await database.into(database.races).insertOnConflictUpdate(
        RacesCompanion.insert(
          slug: race.slug,
          name: race.name,
          description: race.description,
          sourceSlug: const Value.absent(),
        ),
      );
    }
  }

  @override
  Future<List<RaceModel>> getRaces() async {
    final rows = await database.select( database.races ).get();

    return rows .map( (row) => RaceModel(
            slug: row.slug,
            name: row.name,
            description: row.description,
    ),).toList();
  }

  @override
  Future<void> syncAll() async {
    await syncRaces();
    await syncClasses();
    await syncBackgrounds();
    await syncSpells();
    await syncFeats();
    await syncWeapons();
    await syncArmor();
    await syncEquipment();
    await syncMagicItems();
  }

  @override
  Future<void> syncClasses() async {
    final classes = await remoteDatasource.getClasses();

    for (final clazz in classes) {
      await database.into(database.classes).insert( ClassesCompanion.insert(
        slug: clazz.slug,
        name: clazz.name,
        hitDice: clazz.hitDice,
        description: clazz.description,
      ),);
    }
  }

  @override
  Future<void> syncBackgrounds() async {
    final backgrounds = await remoteDatasource.getBackgrounds();

    for (final background in backgrounds) {
      await database.into(database.backgrounds).insert( BackgroundsCompanion.insert(
        slug: background.slug,
        name: background.name,
        description: background.description,
      ),);
    }
  }

  @override
  Future<void> syncSpells() async {}

  @override
  Future<void> syncFeats() async {}

  @override
  Future<void> syncWeapons() async {}

  @override
  Future<void> syncArmor() async {}

  @override
  Future<void> syncEquipment() async {}

  @override
  Future<void> syncMagicItems() async {}

  @override
  Future<List<ClassModel>> getClasses() async {
    final rows = await database.select(database.classes).get();

    return rows.map((row) {
      return ClassModel(
        slug: row.slug,
        name: row.name,
        description: row.description,
        hitDice: row.hitDice,
        progression: const [],
        subclasses: const [],
      );
    }).toList();
  }

  @override
  Future<List<SpellModel>> getSpells() async {
    return [];
  }

  @override
  Future<List<BackgroundModel>> getBackgrounds() async {
    final rows = await database.select(database.backgrounds).get();

    return rows.map((row) {
      return BackgroundModel(
        slug: row.slug,
        name: row.name,
        description: row.description,
      );
    }).toList();
  }
}