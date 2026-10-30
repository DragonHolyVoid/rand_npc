import 'base_open5e_model.dart';

class SpellModel extends BaseOpen5eModel {
  final int level;
  final String school;
  final String description;
  final String? range;
  final String? duration;
  final String? castingTime;

  const SpellModel({
    required super.slug,
    required super.name,
    required this.level,
    required this.school,
    required this.description,
    this.range,
    this.duration,
    this.castingTime,
  });

  factory SpellModel.fromJson( Map<String, dynamic> json ) {
    return SpellModel(
      slug: json['slug'] ?? '',
      name: json['name'] ?? '',
      level: json['level'] ?? 0,
      school: json['school'] ?? '',
      description: json['desc'] ?? '',
      range: json['range'].toString(),
      duration: json['duration'].toString(),
      castingTime: json['casting_time'].toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'slug': slug,
      'name': name,
      'level': level,
      'school': school,
      'desc': description,
      'range': range,
      'duration': duration,
      'casting_time': castingTime,
    };
  }
}