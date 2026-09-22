
import '../Models/Races/proficiency.dart';

class Background {
  final String index;
  final String name;

  final List<Proficiency> startingProficiencies;
  final List<String> languages;
  final List<String> personalityTraits;
  final List<String> ideals;
  final List<String> bonds;
  final List<String> flaws;
  final String featureName;
  final String featureDescription;

  Background({
    required this.index,
    required this.name,
    required this.startingProficiencies,
    required this.languages,
    required this.personalityTraits,
    required this.ideals,
    required this.bonds,
    required this.flaws,
    required this.featureName,
    required this.featureDescription
  });

  factory Background.fromJson( Map<String, dynamic> json) {
    return Background(
      index: json['index'] ?? '',
      name: json['name'] ?? '',
      startingProficiencies: json['starting_proficiencies'] == null ? [] : (json['starting_proficiencies'] as List).map((p) => Proficiency.fromJson(p)).toList(),
      languages: [],
      personalityTraits: [],
      ideals: [],
      bonds: [],
      flaws: [],
      featureName: '',
      featureDescription: ''
    );
  }

}