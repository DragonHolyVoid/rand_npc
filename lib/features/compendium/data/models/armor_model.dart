import 'item_model.dart';

class ArmorModel extends ItemModel {
  final String armorType;
  final int armorClass;
  final bool stealthDisadvantage;

  const ArmorModel({
    required super.slug,
    required super.name,
    required super.description,
    super.source,
    required this.armorType,
    required this.armorClass,
    required this.stealthDisadvantage,
  });

  factory ArmorModel.fromJson( Map<String, dynamic> json ) {
    return ArmorModel(
      slug: json['slug'] ?? '',
      name: json['name'] ?? '',
      description: json['desc'] ?? '',
      source: json['document__slug'],
      armorType: json['armor_type'] ?? '',
      armorClass: json['armor_class'] ?? 0,
      stealthDisadvantage: json['stealth_disadvantage'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'slug': slug,
      'name': name,
      'desc': description,
      'document__slug': source,
      'armor_type': armorType,
      'armor_class': armorClass,
      'stealth_disadvantage': stealthDisadvantage,
    };
  }
}
