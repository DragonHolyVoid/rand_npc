import 'dart:convert';

class Species {
  final int? id;

  final String key;
  final String name;
  final String rawJson;

  const Species({
    this.id,
    required this.key,
    required this.name,
    required this.rawJson
  });

  factory Species.fromMap(Map<String,dynamic> map) {
    return Species(
      id: map['id'] as int?,
      key: map['key'] as String,
      name: map['name'] as String,
      rawJson: map['raw_json'] as String
    );
  }

  Map<String,dynamic> toMap() {
    return {
      'id': id,
      'key': key,
      'name': name,
      'raw_json': rawJson
    };
  }

  Map<String,dynamic> get data {
    return jsonDecode(rawJson) as Map<String,dynamic>; }

  String get displayName { return name; }
}