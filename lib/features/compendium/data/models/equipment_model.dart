import 'item_model.dart';

class EquipmentModel extends ItemModel {
  final String category;

  const EquipmentModel({
    required super.slug,
    required super.name,
    required super.description,
    super.source,
    required this.category,
  });

  factory EquipmentModel.fromJson( Map<String, dynamic> json ) {
    return EquipmentModel(
      slug: json['slug'] ?? '',
      name: json['name'] ?? '',
      description: json['desc'] ?? '',
      source: json['document__slug'],
      category: json['category'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'slug': slug,
      'name': name,
      'desc': description,
      'document__slug': source,
      'category': category,
    };
  }
}