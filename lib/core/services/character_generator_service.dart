import 'dart:math';

import '../../features/characters/domain/ability_scores.dart';
import '../../features/compendium/domain/repositories/compendium_repository.dart';
import '../../features/characters/domain/character.dart';
import 'names_service.dart';
import 'subclass_service.dart';
import '../../features/characters/domain/inventory_item.dart';
import '../../features/characters/domain/character_note.dart';
import '../../features/characters/domain/character_feature.dart';
import '../../features/characters/domain/character_spell.dart';
import '../../features/compendium/data/models/class_model.dart';

class CharacterGeneratorService {
  final CompendiumRepository repository;
  final Random _random = Random();
  final SubclassService subclassService = SubclassService();

  CharacterGeneratorService(this.repository);

  int rollDie(int sides)
  { return _random.nextInt(sides) + 1; }

  int rollAbilityScore()
  {
    final rolls = [
      rollDie(6),
      rollDie(6),
      rollDie(6),
      rollDie(6)
    ];

    rolls.sort();

    return rolls[1] + rolls[2] + rolls[3];
  }

  AbilityScores generateAbilityScores()
  {
    return AbilityScores(
      strength: rollAbilityScore(),
      dexterity: rollAbilityScore(),
      constitution: rollAbilityScore(),
      intelligence: rollAbilityScore(),
      wisdom: rollAbilityScore(),
      charisma: rollAbilityScore(),
    );
  }

  T randomItem<T>( List<T> items, )
  { return items[ _random.nextInt(items.length)]; }

  int calculateLevelOneHp( String hitDice, int constitutionMod, )
  {
    final dice = int.tryParse( hitDice.replaceAll( 'd', '' ) ) ?? 8;

    return dice + constitutionMod;
  }

  List<CharacterFeatureEntity> generateStartingFeatures( ClassModel clazz )
  {
    return clazz.progression .where((level) => level.level <=1,)
      .expand((level) => level.features,) .map((feature) => CharacterFeatureEntity(
        name: feature.name,
        description: feature.description,
        unlockedLevel: feature.levelUnlocked,
        )).toList();
  }

  Future<Character> generateCharacter() async {
    final races = await repository.getRaces();
    final classes = await repository.getClasses();
    final backgrounds = await repository.getBackgrounds();
    final race = randomItem(races);
    final clazz = randomItem(classes);
    final background = randomItem(backgrounds);
    final abilities = generateAbilityScores();
    final hp = calculateLevelOneHp( clazz.hitDice, abilities .constitutionModifier );
    final subclass = subclassService.generateSubclass(clazz.name);

    return Character(
      id: DateTime.now() .microsecondsSinceEpoch .toString(),
      campaignId: null,
      name: NameGenerator.generate( race.name, ),
      race: race.name,
      characterClass: clazz.name,
      subclass: subclass?.name,
      background:  background.name,
      level: 1,
      currentHp: hp,
      maxHp: hp,
      abilities: abilities,
      features: generateStartingFeatures(clazz),
      spells: generateStartingSpells(clazz.name),
      feats: const [],
      inventory: generateStartingEquipment(clazz.name,),
      notes: const <CharacterNote>[],
    );
  }

  List<InventoryItem> generateStartingEquipment( String className )
  {
    switch (className.toLowerCase())
    {
      case 'fighter' : return [
        InventoryItem(
          id: 'longsword',
          itemSlug: 'longsword',
          itemName: 'Longsword',
          itemType: 'Weapon',
          description: 'Martial melee weapon.',
          quantity: 1,
          equipped: true,
        ),
        
        InventoryItem(
          id: 'chainmail',
          itemSlug: 'chainmail',
          itemName: 'Chain Mail',
          itemType: 'Armor',
          description: 'Heavy armor.',
          quantity: 1,
          equipped: true,
        ),
        
        InventoryItem(
          id: 'shield',
          itemSlug: 'shield',
          itemName: 'Shield',
          itemType: 'Armor',
          description: 'Proviedes +2 AC.',
          quantity: 1,
          equipped: true,
        ),];

      case 'wizard': return [
        InventoryItem(
          id: 'spellbook',
          itemSlug: 'spellbook',
          itemName: 'Spellbook',
          itemType: 'Gear',
          description: 'Contains wizard spells.',
          quantity: 1,
          equipped: true,
        ),
        
        InventoryItem(
          id: 'quarterstaff',
          itemSlug: 'quarterstaff',
          itemName: 'Quarterstaff',
          itemType: 'Weapon',
          description: 'Simple melee weapon.',
          quantity: 1,
          equipped: true,
        ),];

      case 'rogue': return [
        InventoryItem(
          id: 'dagger',
          itemSlug: 'dagger',
          itemName: 'Dagger',
          itemType: 'Weapon',
          description: 'Light finesse weapon.',
          quantity: 2,
          equipped: true,
        ),];

      default: return [];
    }
  }

  List<CharacterSpellEntity> generateStartingSpells(String className) {

    switch ( className.toLowerCase()) {
      case 'wizard' : return const [
        CharacterSpellEntity(
          spellSlug: 'magic-missle',
          spellName: 'Magic Missle',
          spellLevel: 1,
          prepared: true
        ),

        CharacterSpellEntity(
          spellSlug: 'sheild',
          spellName: 'Shield',
          spellLevel: 1,
          prepared: true
        )
      ];

      default: return const [];
    }
  }
}

