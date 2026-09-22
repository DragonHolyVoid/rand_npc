import 'class_feature.dart';
import 'proficiency.dart';
import 'saving_throws.dart';
import 'spellcasting.dart';

class CharacterClass {
  final String index;
  final String name;
  final int hitDie;

  final List<Proficiency> proficiencies;
  final List<SavingThrow> savingThrows;
  final List<ClassFeature> features;
  final Spellcasting? spellcasting;

  CharacterClass({
    required this.index,
    required this.name,
    required this.hitDie,
    required this.proficiencies,
    required this.savingThrows,
    required this.features,
    required this.spellcasting,
  });

  factory CharacterClass.fromJson( Map<String, dynamic> json) {
    return CharacterClass(
      index: json['index'],
      name: json['name'],
      hitDie: json['hit_die'],
      proficiencies: (json['procifiencies'] as List ? ?? []).map((p) => Proficiency.fromJson(p)).toList(),
      savingThrows: (json['saving_throws'] as List).map((s) => SavingThrow.fromJson(s)).toList(),
      features: (json['class_levels'] != null) ? [] : [],
      spellcasting: json['spellcasting'] == null ? null : Spellcasting.fromJson(json['spellcasting'])
    );
  }
}