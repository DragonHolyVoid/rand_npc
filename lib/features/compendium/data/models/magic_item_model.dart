import 'item_model.dart';

class MagicItemModel extends ItemModel {
  final String rarity;
  final bool requiresAttunement;

  const MagicItemModel({
    required super.slug,
    required super.name,
    required super.description,
    super.source,
    required this.rarity,
    required this.requiresAttunement,
  });

  factory MagicItemModel.fromJson( Map<String, dynamic> json ) {
    return MagicItemModel(
      slug: json['slug'] ?? '',
      name: json['name'] ?? '',
      description: json['desc'] ?? '',
      source: json['document__slug'],
      rarity: json['rarity'] ?? '',
      requiresAttunement: json['attunement'] ?.toString().isNotEmpty ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'slug': slug,
      'name': name,
      'desc': description,
      'document__slug': source,
      'rarity': rarity,
      'attunement': requiresAttunement,
    };
  }
}