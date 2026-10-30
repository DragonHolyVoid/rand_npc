import 'base_open5e_model.dart';

class RaceModel extends BaseOpen5eModel {
  final String description;
  final String? age;
  final String? size;
  final String? speed;

  const RaceModel({
    required super.slug,
    required super.name,
    required this.description,
    this.age,
    this.size,
    this.speed,
  });

  factory RaceModel.fromJson( Map<String, dynamic> json ) {

    return RaceModel(
      slug: json['slug'] ?? '',
      name: json['name'] ?? '',
      description: json['desc'] ?? '',
      age: json['age'].toString(),
      size: json['size'].toString(),
      speed: json['speed'].toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'slug': slug,
      'name': name,
      'desc': description,
      'age': age,
      'size': size,
      'speed': speed,
    };
  }
}