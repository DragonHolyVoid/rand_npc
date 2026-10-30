import 'ability_scores.dart';
import 'character_note.dart';
import 'inventory_item.dart';
import 'character_feature.dart';
import 'character_spell.dart';
import 'character_feat.dart';

class Character {
  final String id;
  final String? campaignId;
  final String name;
  final String race;
  final String characterClass;
  final String? subclass;
  final String background;
  final int level;
  final int currentHp;
  final int maxHp;
  final AbilityScores abilities;
  final List<CharacterFeatureEntity> features;
  final List<CharacterSpellEntity> spells;
  final List<CharacterFeatEntity> feats;
  final List<InventoryItem> inventory;
  final List<CharacterNote> notes;

  const Character({
    required this.id,
    required this.campaignId,
    required this.name,
    required this.race,
    required this.characterClass,
    required this.subclass,
    required this.background,
    required this.level,
    required this.currentHp,
    required this.maxHp,
    required this.abilities,
    required this.features,
    required this.spells,
    required this.feats,
    required this.inventory,
    required this.notes,
  });

  Character copyWith({
    String? campaignId,
    int? level,
    int? currentHp,
    int? maxHp,
    List<CharacterFeatureEntity>? features,
    List<CharacterNote>? notes,
    List<CharacterSpellEntity>? spells,
    AbilityScores? abilities,
    List<CharacterFeatEntity>? feats
  }) { 
    return Character(
      id: id,
      campaignId: campaignId ?? this.campaignId,
      name: name,
      race: race,
      characterClass: characterClass,
      subclass: subclass,
      background: background,
      level: level ?? this.level,
      currentHp: currentHp ?? this.currentHp,
      maxHp: maxHp ?? this.maxHp,
      abilities: abilities ?? this.abilities,
      features: features ?? this.features,
      spells: spells ?? this.spells,
      feats: feats ?? this.feats,
      inventory: inventory,
      notes: notes ?? this.notes,
    );
  }
}
