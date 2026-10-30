import '../../features/characters/domain/ability_scores.dart';
import '../../features/characters/domain/character_skill.dart';

class SkillService{
  List<CharacterSkillEntity> generateSkills(String characterClass, AbilityScores abilities, int proficiencyBonus) {
    return [
      CharacterSkillEntity(
        name: 'Acrobatics',
        governingAbility: 'DEX',
        modifier: abilities.dexterityModifier,
        proficient: false,
      ),
      CharacterSkillEntity(
        name: 'Animal Handling',
        governingAbility: 'WIS',
        modifier: abilities.wisdomModifier,
        proficient: false,
      ),
      CharacterSkillEntity(
        name: 'Arcana',
        governingAbility: 'INT',
        modifier: abilities.intelligenceModifier,
        proficient: false,
      ),
      CharacterSkillEntity(
        name: 'Athletics',
        governingAbility: 'STR',
        modifier: abilities.strengthModifier,
        proficient: false,
      ),
      CharacterSkillEntity(
        name: 'Deception',
        governingAbility: 'CHA',
        modifier: abilities.charismaModifier,
        proficient: false,
      ),
      CharacterSkillEntity(
        name: 'History',
        governingAbility: 'INT',
        modifier: abilities.intelligenceModifier,
        proficient: false,
      ),
      CharacterSkillEntity(
        name: 'Insight',
        governingAbility: 'WIS',
        modifier: abilities.wisdomModifier,
        proficient: false,
      ),
      CharacterSkillEntity(
        name: 'Intimidation',
        governingAbility: 'CHA',
        modifier: abilities.charismaModifier,
        proficient: false,
      ),
      CharacterSkillEntity(
        name: 'Investigation',
        governingAbility: 'INT',
        modifier: abilities.intelligenceModifier,
        proficient: false,
      ),
      CharacterSkillEntity(
        name: 'Medicine',
        governingAbility: 'WIS',
        modifier: abilities.wisdomModifier,
        proficient: false,
      ),
      CharacterSkillEntity(
        name: 'Nature',
        governingAbility: 'INT',
        modifier: abilities.intelligenceModifier,
        proficient: false,
      ),
      CharacterSkillEntity(
        name: 'Perception',
        governingAbility: 'WIS',
        modifier: abilities.wisdomModifier,
        proficient: false,
      ),
      CharacterSkillEntity(
        name: 'Performance',
        governingAbility: 'CHA',
        modifier: abilities.charismaModifier,
        proficient: false,
      ),
      CharacterSkillEntity(
        name: 'Persuasion',
        governingAbility: 'CHA',
        modifier: abilities.charismaModifier,
        proficient: false,
      ),
      CharacterSkillEntity(
        name: 'Religion',
        governingAbility: 'INT',
        modifier: abilities.intelligenceModifier,
        proficient: false,
      ),
      CharacterSkillEntity(
        name: 'Sleight of Hand',
        governingAbility: 'DEX',
        modifier: abilities.dexterityModifier,
        proficient: false,
      ),
      CharacterSkillEntity(
        name: 'Stealth',
        governingAbility: 'DEX',
        modifier: abilities.dexterityModifier,
        proficient: false,
      ),
      CharacterSkillEntity(
        name: 'Survival',
        governingAbility: 'WIS',
        modifier: abilities.wisdomModifier,
        proficient: false,
      ),
    ];
  }

  bool isSkillProficient( String className, String skillName) {
    switch (className.toLowerCase()) {
      case 'wizard' : return [ 'Arcana', 'History' ].contains(skillName);
      case 'fighter' : return [ 'Athletics', 'Intimidation' ].contains(skillName);
      case 'cleric' : return [ 'Insight', 'Religion' ].contains(skillName);
      case 'rogue' : return [ 'Stealth', 'Sleight of Hand' ].contains(skillName);

      default: return false;
    }
  }

  int applyModifier(int baseModifier, bool proficient, int proficiencyBonus) {
    return proficient ? baseModifier + proficiencyBonus : baseModifier;
  }
}