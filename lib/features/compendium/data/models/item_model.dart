import 'base_open5e_model.dart';

abstract class ItemModel extends BaseOpen5eModel {
  final String description;
  final String? source;

  const ItemModel({
    required super.slug,
    required super.name,
    required this.description,
    this.source,
  });
}