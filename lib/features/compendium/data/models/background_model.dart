import 'base_open5e_model.dart';

class BackgroundModel extends BaseOpen5eModel {
  final String description;

  const BackgroundModel({
    required super.slug,
    required super.name,
    required this.description,
  });

  factory BackgroundModel.fromJson( Map<String, dynamic> json ) {
    return BackgroundModel(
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