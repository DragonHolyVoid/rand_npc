import '../../features/characters/domain/character.dart'
    as domain;

import '../../features/characters/domain/character_feat.dart';

class CharacterProgressionService {
  int proficiencyBonus( int level) {
    if (level <= 4 ) return 2;
    if (level <= 8 ) return 3;
    if (level <= 12 ) return 4;
    if (level <= 16 ) return 5;

    return 6;
  }

  bool grantsAsi( int level) { return [ 4, 8, 12, 16, 19].contains(level); }
  bool grantsFeat( int level) { return [ 4, 8, 12, 16, 19].contains(level); }

  int calculateHpIncrease(String characterClass) {
    switch (characterClass.toLowerCase()) {
      case 'barbarian':
        return 7;
      case 'fighter': 
      case 'paladin': 
      case 'ranger': 
        return 6;
      case 'bard': 
      case 'cleric': 
      case 'druid': 
      case 'monk': 
      case 'rogue': 
      case 'warlock':
        return 5; 
      case 'sorcerer': 
      case 'wizard': 
        return 4;
      default: return 5;
    }
  }

  domain.Character levelUp(domain.Character character) {
    final hpGain = calculateHpIncrease(character.characterClass);

    var updated = character.copyWith(
      level: character.level + 1,
      currentHp: character.currentHp + hpGain,
      maxHp: character.maxHp + hpGain
    );

    if (grantsAsi(updated.level)) updated = applyAbilityScoreIncrease(updated);

    if (grantsFeat(updated.level)) updated = applyFeat(updated);

    return updated;
  }

  domain.Character applyAbilityScoreIncrease(domain.Character character) {
    switch( character.characterClass.toLowerCase()) {
      case 'wizard': return character.copyWith(
        abilities: character.abilities.copyWith(
          intelligence: character.abilities.intelligence + 2)
      );

      case 'cleric': return character.copyWith(
        abilities: character.abilities.copyWith(
          wisdom: character.abilities.wisdom + 1,
          constitution: character.abilities.constitution + 1)
      );

      case 'fighter': return character.copyWith(
        abilities: character.abilities.copyWith(
          strength: character.abilities.strength + 1,
          constitution: character.abilities.constitution + 1)
      );

      case 'rogue': return character.copyWith(
        abilities: character.abilities.copyWith(
          dexterity: character.abilities.dexterity + 2)
      );

      default: return character.copyWith(
        abilities: character.abilities.copyWith(
          constitution: character.abilities.constitution + 1,
          strength: character.abilities.strength + 1)
      );
    }
  }

  CharacterFeatEntity? featForClass( String className) {
    switch ( className.toLowerCase()) {
      case 'fighter': return const CharacterFeatEntity(
        featSlug: 'tough',
        name: 'Tough',
        description: 'Increase hit points.',
      );

      case 'wizard': return const CharacterFeatEntity(
        featSlug: 'magic initiate',
        name: 'Magic Initiate',
        description: 'Learn additional spells.',
      );

      case 'cleric': return const CharacterFeatEntity(
        featSlug: 'healer',
        name: 'Healer',
        description: 'Improved healing ability.',
      );

      default: return null;
    }
  }

  domain.Character applyFeat( domain.Character character) {
    final feat = featForClass(character.characterClass);

    if (feat == null) return character;

    return character.copyWith( feats: [...character.feats, feat]);
  }
}