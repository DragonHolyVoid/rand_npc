import 'package:rand_npc/core/constants/api_constants.dart';
import '../models/background_model.dart';
import '../models/class_model.dart';
import '../models/subclass_model.dart';
import '../models/spell_model.dart';
import '../models/race_model.dart';
import '../models/weapon_model.dart';
import '../models/armor_model.dart';
import '../models/equipment_model.dart';
import '../models/magic_item_model.dart';
import '../models/source_model.dart';
import '../models/feat_model.dart';

import 'pagination_service.dart';

abstract class Open5eRemoteDatasource {
  Future<List<RaceModel>> getRaces();

  Future<List<ClassModel>> getClasses();

  Future<List<SubclassModel>> getSubclasses();

  Future<List<BackgroundModel>> getBackgrounds();

  Future<List<SpellModel>> getSpells();

  Future<List<FeatModel>> getFeats();

  Future<List<WeaponModel>> getWeapons();

  Future<List<ArmorModel>> getArmor();

  Future<List<EquipmentModel>> getEquipment();

  Future<List<MagicItemModel>> getMagicItems();

  Future<List<SourceModel>> getSources();
}

class Open5eRemoteDatasourceImpl implements Open5eRemoteDatasource {
  final PaginationService pagination;

  Open5eRemoteDatasourceImpl( this.pagination );

  @override
  Future<List<RaceModel>> getRaces() async {
    final results = await pagination.getAllPages( ApiConstants.species );

    return results.map( RaceModel.fromJson ).toList();
  }

  @override
  Future<List<ClassModel>> getClasses() async {
    final results = await pagination.getAllPages( ApiConstants.classes );

    return results.map( ClassModel.fromJson ).toList();
  }

  @override
  Future<List<BackgroundModel>> getBackgrounds() async {
    final results = await pagination.getAllPages( ApiConstants.backgrounds );

    return results.map( BackgroundModel.fromJson ).toList();
  }

  @override
  Future<List<SpellModel>> getSpells() async {
    final results = await pagination.getAllPages( ApiConstants.spells );

    return results.map( SpellModel.fromJson ).toList();
  }

  @override
  Future<List<FeatModel>> getFeats() async {
    final results = await pagination.getAllPages( ApiConstants.feats );

    return results.map(FeatModel.fromJson).toList();
  }

  @override
  Future<List<WeaponModel>> getWeapons() async {
    final results = await pagination.getAllPages( ApiConstants.weapons );

    return results.map( WeaponModel.fromJson ).toList();
  }

  @override
  Future<List<ArmorModel>> getArmor() async {
    final results = await pagination.getAllPages( ApiConstants.armor );

    return results.map( ArmorModel.fromJson ).toList();
  }

  @override
  Future<List<EquipmentModel>> getEquipment() async {
    final results = await pagination.getAllPages( ApiConstants.weapons );

    return results.map( EquipmentModel.fromJson ).toList();
  }

  @override
  Future<List<MagicItemModel>> getMagicItems() async {
    final results = await pagination.getAllPages( ApiConstants.magicitems );

    return results.map(MagicItemModel.fromJson).toList();
  }

  @override
  Future<List<SourceModel>> getSources() async {
    final results = await pagination.getAllPages( ApiConstants.documents );

    return results.map( SourceModel.fromJson ).toList();
  }

  @override
  Future<List<SubclassModel>> getSubclasses() async {
    return [];
  }
}