import 'dart:math';

import '../Models/character.dart';
import '../Models/backgrounds.dart';
import '../Models/Classes/character_class.dart';
import '../Models/Races/race.dart';
import '../Models/stats.dart';
import '../Data/names.dart';
import '../Models/skills.dart';
import 'class_service.dart';
import 'race_service.dart';
import 'background_service.dart';
import 'skill_service.dart';


class CharacterGenerator {

  static final Random _random = Random();

  static List<Race> races = [];
  static List<CharacterClass> classes = [];
  static List<Background> backgrounds = [];
  static List<Skill> skills = [];

  static Future<void> initialize() async {
    races = await RaceService.getAllRaces();
    classes = await ClassService.getAllClasses();
    backgrounds = await BackgroundService.getAllBackgrounds();
    skills = await SkillService.getAllSkills();
  }

  static int _rollStat() {
    List<int> dice = List.generate(4,(_) => _random.nextInt(6) + 1);

    dice.sort();
    return dice.skip(1).reduce((a,b)=>a+b);
  }

  static Stats _generateStats() {
    return Stats(
      strength: _rollStat(),
      dexterity: _rollStat(),
      constitution: _rollStat(),
      intelligence: _rollStat(),
      wisdom: _rollStat(),
      charisma: _rollStat()
    );
  }

  static void _applyRaceBonuses( Race race, Stats stats) {
    for (final bonus in race.abilityBonuses) {
      switch (bonus.ability) {
        case 'STR': stats.strength += bonus.bonus;
        break;
        case 'DEX': stats.dexterity += bonus.bonus;
        break;
        case 'CON': stats.constitution += bonus.bonus;
        break;
        case 'INT': stats.intelligence += bonus.bonus;
        break;
        case 'WIS': stats.wisdom += bonus.bonus;
        break;
        case 'CHA': stats.charisma += bonus.bonus;
        break;
      }
    }
  }

  static int _abilityMod( int score) {
    return ((score - 10) / 2).floor();
  }

  static int _calculateLevelOneHp(int hitDie, int constitution) {
    return hitDie + _abilityMod(constitution);
  }

  static Future<Character> generate() async {
    final race = races[_random.nextInt(races.length)];
    final characterClass = classes[_random.nextInt(classes.length)];
    final stats = _generateStats();
    final background = backgrounds[_random.nextInt(backgrounds.length)];
    final characterSkills = List<Skill>.from(skills);

    _applyRaceBonuses( race, stats);
    
    final name = NameGenerator.generate(race.name);

    return Character(
      name: name,
      race: race,
      characterClass: characterClass,
      strength: stats.strength,
      dexterity: stats.dexterity,
      constitution: stats.constitution,
      intelligence: stats.intelligence,
      wisdom: stats.wisdom,
      charisma: stats.charisma,
      skills: characterSkills,
      hitPoints: _calculateLevelOneHp( characterClass.hitDie, stats.constitution),
      background: background
    );
  }

}

