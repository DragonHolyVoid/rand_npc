import 'base_open5e_model.dart';
import 'level_feature_model.dart';

class SubclassModel extends BaseOpen5eModel {
  final String parentClass;
  final String description;
  final List<LevelFeatureModel> progression;

  const SubclassModel({
    required super.slug,
    required super.name,
    required this.parentClass,
    required this.description,
    required this.progression,
  });

  factory SubclassModel.fromJson( Map<String, dynamic> json ) {
    return SubclassModel(
      slug: json['slug'] ?? '',
      name: json['name'] ?? '',
      parentClass: json['class_name'] ?? '',
      description: json['desc'] ?? '',
      progression: const [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'slug': slug,
      'name': name,
      'class_name': parentClass,
      'desc': description,
    };
  }
}