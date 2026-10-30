import 'base_open5e_model.dart';
import 'level_feature_model.dart';
import 'subclass_model.dart';

class ClassModel extends BaseOpen5eModel {
  final String description;
  final String hitDice;
  final List<LevelFeatureModel> progression;
  final List<SubclassModel> subclasses;

  const ClassModel({
    required super.slug,
    required super.name,
    required this.description,
    required this.hitDice,
    required this.progression,
    required this.subclasses
  });

  factory ClassModel.fromJson( Map<String, dynamic> json ) {
    return ClassModel(
      slug: json['slug'] ?? '',
      name: json['name'] ?? '',
      description: json['desc'] ?? '',
      hitDice: json['hit_dice'] ?? '',
      progression: [],
      subclasses: [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'slug': slug,
      'name': name,
      'desc': description,
      'hit_dice': hitDice,
    };
  }

  ClassModel copyWith({
    String? slug,
    String? name,
    String? description,
    String? hitDice,
    List<LevelFeatureModel>? progression,
    List<SubclassModel>? subclasses
  }) {
    return ClassModel(
      slug: slug ?? this.slug,
      name: name ?? this.name,
      description: description ?? this.description,
      hitDice: hitDice ?? this.hitDice,
      progression: progression ?? this.progression,
      subclasses: subclasses ?? this.subclasses
    );
  }
}