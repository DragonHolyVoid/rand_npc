import 'base_open5e_model.dart';

class SourceModel extends BaseOpen5eModel {
  final String? type;

  const SourceModel({
    required super.slug,
    required super.name,
    this.type,
  });

  factory SourceModel.fromJson( Map<String, dynamic> json ) {
    return SourceModel(
      slug: json['slug'] ?? '',
      name: json['name'] ?? '',
      type: json['type'].toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'slug': slug,
      'name': name,
      'type': type,
    };
  }
}