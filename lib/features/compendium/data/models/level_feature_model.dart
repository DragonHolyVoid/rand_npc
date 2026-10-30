import 'feature_model.dart';

class LevelFeatureModel {
  final int level;
  final List<FeatureModel> features;

  const LevelFeatureModel({
    required this.level,
    required this.features,
  });

  factory LevelFeatureModel.fromJson( Map<String, dynamic> json ) {
    return LevelFeatureModel(
      level: json['level'] ?? 1,
      features: const [],
    );
  }

  Map<String, dynamic> toJson() { return { 'level': level }; }
}