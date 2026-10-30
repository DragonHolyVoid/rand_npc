import 'base_open5e_model.dart';

class FeatModel extends BaseOpen5eModel {
  final String description;

  const FeatModel({
    required super.slug,
    required super.name,
    required this.description,
  });

  factory FeatModel.fromJson( Map<String, dynamic> json ) {
    return FeatModel(
      slug: json['slug'] ?? '',
      name: json['name'] ?? '',
      description: json['desc'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'slug': slug,
      'name': name,
      'desc': description,
    };
  }
}