import 'item_model.dart';

class WeaponModel extends ItemModel {
  final String damageDice;
  final String damageType;
  final bool finesse;
  final bool ranged;

  const WeaponModel({
    required super.slug,
    required super.name,
    required super.description,
    super.source,
    required this.damageDice,
    required this.damageType,
    required this.finesse,
    required this.ranged,
  });

  factory WeaponModel.fromJson( Map<String, dynamic> json ) {
    return WeaponModel(
      slug: json['slug'] ?? '',
      name: json['name'] ?? '',
      description: json['desc'] ?? '',
      source: json['document__slug'],
      damageDice: json['damage_dice'] ?? '',
      damageType: json['damage_type'] ?? '',
      finesse: json['finesse'] ?? false,
      ranged: json['ranged'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'slug': slug,
      'name': name,
      'desc': description,
      'document__slug': source,
      'damage_dice': damageDice,
      'damage_type': damageType,
      'finesse': finesse,
      'ranged': ranged,
    };
  }
}