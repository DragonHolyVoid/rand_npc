import 'ability_bonus.dart';
import 'language.dart';
import 'proficiency.dart';
import 'racial_traits.dart';

class Race {
  final String index;
  final String name;
  final int speed;
  final String age;
  final String size;
  final String sizeDescription;

  final List<AbilityScoreBonus> abilityBonuses;
  final List<Language> languages;
  final List<Proficiency> startingProficiencies;
  final List<RaceTrait> traits;

  Race({
    required this.index,
    required this.name,
    required this.speed,
    required this.age,
    required this.size,
    required this.sizeDescription,
    required this.abilityBonuses,
    required this.languages,
    required this.startingProficiencies,
    required this.traits,
  });

  factory Race.fromJson(Map<String, dynamic> json) {
    return Race(
      index: json['index'],
      name: json['name'],
      speed: json['speed'],
      age: json['age'] ?? '',
      size: json['size'] ?? '',
      sizeDescription: json['size_description'] ?? '',
      abilityBonuses: ( json['ability_bonuses'] as List).map( (bonus) => AbilityScoreBonus.fromJson(bonus)).toList(),
      languages: (json['languages'] as List).map( (lang) => Language.fromJson(lang)).toList(),
      startingProficiencies: (json['starting_proficiencies'] as List? ?? []).map( (prof) => Proficiency.fromJson(prof)).toList(),
      traits: (json['traits'] as List).map((trait) => RaceTrait.fromJson(trait)).toList(),
    );
  }
}