import '../../data/models/race_model.dart';
import '../../data/models/class_model.dart';
import '../../data/models/spell_model.dart';
import '../../data/models/background_model.dart';

abstract class CompendiumRepository {
  Future<void> syncAll();
  Future<void> syncRaces();
  Future<void> syncClasses();
  Future<void> syncBackgrounds();
  Future<void> syncSpells();
  Future<void> syncFeats();
  Future<void> syncWeapons();
  Future<void> syncArmor();
  Future<void> syncEquipment();
  Future<void> syncMagicItems();

  Future<List<RaceModel>> getRaces();

  Future<List<ClassModel>> getClasses();

  Future<List<BackgroundModel>> getBackgrounds();

  Future<List<SpellModel>> getSpells();
}