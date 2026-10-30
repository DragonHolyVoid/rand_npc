import '../../../../core/database/app_database.dart';

import '../../domain/character.dart' as domain;

import '../../domain/repositories/character_repository.dart';
import 'package:drift/drift.dart';
import '../../domain/ability_scores.dart';
import '../../domain/inventory_item.dart';
import '../../domain/character_note.dart';
import '../../domain/character_feature.dart';
import '../../domain/character_feat.dart';
import '../../domain/character_spell.dart';

class CharacterRepositoryImpl implements CharacterRepository {
  final AppDatabase database;

  CharacterRepositoryImpl( this.database );

  @override
  Future<void> saveCharacter( domain.Character character ) async {
    await database.into(database.characters).insert(
      CharactersCompanion.insert(
        id: character.id,
        campaignId: Value(character.campaignId),
        name: character.name,
        race: character.race,
        characterClass: character.characterClass,
        subclass: Value(character.subclass),
        background: character.background,
        level: Value(character.level),
        currentHp: character.currentHp,
        maxHp: character.maxHp,
        strength: character.abilities.strength,
        dexterity: character.abilities.dexterity,
        constitution: character.abilities.constitution,
        intelligence: character.abilities.intelligence,
        wisdom: character.abilities.wisdom,
        charisma: character.abilities.charisma,
        createdAt: DateTime.now(),
      ),
    );
    
    for (final item in character.inventory) {
      await database.into(database.inventory).insert(
        InventoryCompanion.insert(
          id: item.id,
          characterId: character.id,
          itemSlug: item.itemSlug,
          itemName: item.itemName,
          itemType: item.itemType,
          quantity: Value(item.quantity),
          equipped: Value(item.equipped),
        ),
      );
    }

    await saveFeats(character.id, character.feats);
    await saveSpells(character.id, character.spells);
  }

  @override
  Future<void> deleteCharacter( String characterId ) async {
    await (database.delete(database.characters)
      ..where((tbl) =>tbl.id.equals(characterId))).go();
  }

  @override
  Future<List<domain.Character>> getCharacters() async {
    final rows = await database.select(database.characters).get();

    return rows.map((row) {
      return domain.Character(
        id: row.id,
        campaignId: row.campaignId,
        name: row.name,
        race: row.race,
        characterClass: row.characterClass,
        subclass: row.subclass,
        background: row.background,
        level: row.level,
        currentHp: row.currentHp,
        maxHp: row.maxHp,

        abilities: AbilityScores(
          strength: row.strength,
          dexterity: row.dexterity,
          constitution: row.constitution,
          intelligence: row.intelligence,
          wisdom: row.wisdom,
          charisma: row.charisma,
        ),

        features: const [],
        spells: const [],
        feats: const [],
        inventory: const [],
        notes: const [],
      );
    }).toList();
  }

  @override
  Future<domain.Character?> getCharacter( String characterId ) async {
    final row = await (database.select( database.characters )
      ..where((tbl) => tbl.id.equals(characterId))).getSingleOrNull();

    if (row == null) return null;

    return domain.Character(
      id: row.id,
      campaignId: row.campaignId,
      name: row.name,
      race: row.race,
      characterClass: row.characterClass,
      subclass: row.subclass,
      background: row.background,
      level: row.level,
      currentHp: row.currentHp,
      maxHp: row.maxHp,

      abilities: AbilityScores(
        strength: row.strength,
        dexterity: row.dexterity,
        constitution: row.constitution,
        intelligence: row.intelligence,
        wisdom: row.wisdom,
        charisma: row.charisma,
      ),

      features: await loadFeatures(row.id),
      spells: await loadSpells(row.id),
      feats: await loadFeats(row.id),
      inventory: await loadInventory(row.id),
      notes: await loadNotes(row.id),
    );
  }

  Future<List<InventoryItem>> loadInventory( String characterId ) async {
    final rows = await (database.select(database.inventory)
      ..where((tbl) => tbl.characterId.equals(characterId))).get();

    return rows.map((row) { return
    InventoryItem(
      id: row.id,
      itemSlug: row.itemSlug,
      itemName: row.itemName,
      itemType: row.itemType,
      description: '',
      quantity: row.quantity,
      equipped: row.equipped,
      
    );}).toList();
  }

  Future<List<CharacterFeatureEntity>> loadFeatures( String characterId) async {

    final rows = await (database.select(database.characterFeatures)
      ..where((tbl) => tbl.characterId.equals(characterId))
    ).get();

    return rows.map((row) {
      return CharacterFeatureEntity(
        name: row.featureName,
        description: row.description,
        unlockedLevel: row.unlockedLevel
      );
    }).toList();
  }

  Future<void> saveFeatures(String characterId, List<CharacterFeatureEntity> features) async {
    
    for (final feature in features) {
      await database.into(database.characterFeatures).insert(CharacterFeaturesCompanion.insert(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        characterId: characterId,
        featureName: feature.name,
        description: feature.description,
        unlockedLevel: feature.unlockedLevel
      ));
    }
  }

  @override
  Future<void> updateCharacter( domain.Character character ) async {
    await database.update(database.characters).replace(
        CharactersCompanion(
          id: Value(character.id),
          campaignId: Value(character.campaignId),
          name: Value(character.name),
          race: Value(character.race),
          characterClass: Value( character.characterClass ),
          subclass: Value( character.subclass ),
          background: Value( character.background ),
          level: Value( character.level ),
          currentHp: Value( character.currentHp ),
          maxHp: Value( character.maxHp ),
          strength: Value( character.abilities.strength),
          dexterity: Value(character.abilities.dexterity),
          constitution: Value(character.abilities.constitution),
          intelligence: Value(character.abilities.intelligence),
          wisdom: Value(character.abilities.wisdom),
          charisma: Value(character.abilities.charisma),
          createdAt: Value( DateTime.now() ),
        ),
    );
  }

  @override
Future<List<domain.Character>> getCharactersByCampaign( String campaignId ) async {
  final rows = await (database.select(database.characters)
    ..where((tbl) => tbl.campaignId.equals(campaignId))).get();

  return rows.map((row) { return domain.Character(
      id: row.id,
      campaignId: row.campaignId,
      name: row.name,
      race: row.race,
      characterClass: row.characterClass,
      subclass: row.subclass,
      background: row.background,
      level: row.level,
      currentHp: row.currentHp,
      maxHp: row.maxHp,

      abilities: AbilityScores(
        strength: row.strength,
        dexterity: row.dexterity,
        constitution: row.constitution,
        intelligence: row.intelligence,
        wisdom: row.wisdom,
        charisma: row.charisma,
      ),

      features: const [],
      spells: const [],
      feats: const [],
      inventory: const [],
      notes: const [],
    );}).toList();
  }

  Future<List<CharacterNote>> loadNotes( String characterId) async {

    final rows = await (database.select(database.notes,)
      ..where( (tbl) => tbl.characterId.equals(characterId))).get();

    return rows.map((row) {return CharacterNote(
      id: row.id,
      title: row.title,
      content: row.content,
      createdAt: row.createdAt,
    );
    }).toList();
  }

  Future<void> saveNote(String characterId, CharacterNote note,) async {

    await database.into(database.notes).insert(NotesCompanion.insert(
      id: note.id,
      characterId: Value(characterId),
      title: note.title,
      content: note.content,
      createdAt: note.createdAt,
    ));
  }

  Future<List<CharacterFeatEntity>> loadFeats(String characterId) async {
    final rows = await (database.select(database.characterFeats)
      ..where((tbl) => tbl.characterId.equals(characterId))).get();

    return rows.map((row) {
      return CharacterFeatEntity(featSlug: row.featSlug, name: row.featName, description: row.description);
    }).toList();
  }

  Future<void> saveFeats(String characterId, List<CharacterFeatEntity> feats) async {
    for (final feat in feats) {
      await database.into(database.characterFeats).insert(CharacterFeatsCompanion.insert(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        characterId: characterId,
        featSlug: feat.featSlug,
        featName: feat.name,
        description: feat.description
      ));
    }
  }

  Future<List<CharacterSpellEntity>> loadSpells(String characterId) async {
    final rows = await (database.select(database.characterSpells)
      ..where((tbl) => tbl.characterId.equals(characterId))).get();

    return rows.map((row) {
      return CharacterSpellEntity(
        spellSlug: row.spellSlug, 
        spellName: row.spellName, 
        spellLevel: row.spellLevel, 
        prepared: row.prepared);
    }).toList();
  }

  Future<void> saveSpells(String characterId, List<CharacterSpellEntity> spells) async {
    for (final spell in spells) {
      await database.into(database.characterSpells).insert(CharacterSpellsCompanion.insert(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        characterId: characterId,
        spellSlug: spell.spellSlug,
        spellName: spell.spellName,
        spellLevel: spell.spellLevel,
        prepared: Value(spell.prepared),
      ));
    }
  }
}