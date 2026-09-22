import 'Races/race.dart';
import 'Classes/character_class.dart';
import 'backgrounds.dart';
import 'skills.dart';

class Character{
  final String name;
  final Race race;
  final CharacterClass characterClass;
  final Background background;
  final List<Skill> skills;

  final int strength;
  final int dexterity;
  final int constitution;
  final int intelligence;
  final int wisdom;
  final int charisma;

  final int hitPoints;

  Character({
    required this.name,
    required this.race,
    required this.characterClass,
    required this.background,
    required this.skills,
    required this.strength,
    required this.dexterity,
    required this.constitution,
    required this.intelligence,
    required this.wisdom,
    required this.charisma,
    required this.hitPoints
  });

  int getAbilityModifier(String ability) {
    switch (ability) {
      case 'STR': return ((strength - 10)/ 2).floor();
      case 'DEX': return ((dexterity - 10)/ 2).floor();
      case 'CON': return ((constitution - 10)/ 2).floor();
      case 'INT': return ((intelligence - 10)/ 2).floor();
      case 'WIS': return ((wisdom - 10)/ 2).floor();
      case 'CHA': return ((charisma - 10)/ 2).floor();
      default: return 0;
    }
  }
}