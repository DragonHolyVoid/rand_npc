import 'dart:convert';

class CharacterClass {
  final int? id;

  final String key;
  final String name;

  final String rawJson;

  const CharacterClass({
    this.id,
    required this.key,
    required this.name,
    required this.rawJson
  });

  String get hitDie {
    final dynamic value = data['hit_dice'];

    if (value == null) return 'D8';

    return value.toString();
  }

  factory CharacterClass.fromMap(Map<String,dynamic> map) {
    return CharacterClass(
      id: map['id'] as int?,
      key: map['key'] as String,
      name: map['name'] as String,
      rawJson: map['raw_json'] as String,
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
    return jsonDecode(rawJson) as Map<String,dynamic>;
  }

  List<String> get primaryAbilities {
    switch(name.toLowerCase()) {
      case 'wizard': return ['intelligence'];
      case 'fighter': return ['strength'];
      case 'rogue': return ['dexterity'];
      case 'cleric': return ['wisdom'];
      case 'bard': return ['charisma'];
      case 'barbarian': return ['strength', 'constitution'];
      case 'paladin': return ['strength', 'charisma'];

      default: return [];
    }
  }

  Map<String,int> optimizeScores(List<int> scores, CharacterClass dndClass) {
    if (scores.length != 6) {
      throw ArgumentError('Exactly 6 ability scores are required.'); }
    
    final sortedScores = List<int>.from(scores);

    sortedScores.sort((a,b) => b.compareTo(a));

    switch(dndClass.name.toLowerCase()) {
      case 'wizard': return {
        'intelligence': sortedScores[0],
        'constitution': sortedScores[1],
        'dexterity': sortedScores[2],
        'wisdom': sortedScores[3],
        'charisma': sortedScores[4],
        'strength': sortedScores[5],
      };
      case 'fighter': return {
        'strength': sortedScores[0],
        'constitution': sortedScores[1],
        'dexterity': sortedScores[2],
        'wisdom': sortedScores[3],
        'charisma': sortedScores[4],
        'intelligence': sortedScores[5],
      };
      case 'rogue': return {
        'dexterity': sortedScores[0],
        'constitution': sortedScores[1],
        'intelligence': sortedScores[2],
        'wisdom': sortedScores[3],
        'charisma': sortedScores[4],
        'strength': sortedScores[5],
      };
      case 'cleric': return {
        'wisdom': sortedScores[0],
        'constitution': sortedScores[1],
        'strength': sortedScores[2],
        'charisma': sortedScores[3],
        'dexterity': sortedScores[4],
        'intelligence': sortedScores[5],
      };
      default: return {
        'strength': sortedScores[0],
        'dexterity': sortedScores[1],
        'constitution': sortedScores[2],
        'intelligence': sortedScores[3],
        'wisdom': sortedScores[4],
        'charisma': sortedScores[5],
      };
    }
  }

  String get displayName { return name; }
}