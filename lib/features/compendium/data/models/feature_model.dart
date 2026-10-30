class FeatureModel {
  final String name;
  final String description;
  final int levelUnlocked;

  const FeatureModel({
    required this.name,
    required this.description,
    required this.levelUnlocked,
  });

  factory FeatureModel.fromJson( Map<String, dynamic> json ) {
    return FeatureModel(
      name: json['name'] ?? '',
      description: json['desc'] ?? '',
      levelUnlocked: json['level'] ?? 1,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'desc': description,
      'level': levelUnlocked,
    };
  }
}