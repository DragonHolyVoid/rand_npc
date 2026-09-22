

class Skill{
  final String index;
  final String name;
  final String description;
  final String abilityScore;
  final bool proficient;

  Skill({
    required this.index,
    required this.name,
    required this.description,
    required this.abilityScore,
    this.proficient = false,
  });

  factory Skill.fromJson( Map<String, dynamic> json) {
    return Skill(
      index: json['index'],
      name: json['name'],
      description: (json['desc'] as List?) ?.join('\n') ?? '',
      abilityScore: json['ability_score'] ['name'],
    );
  }

  Skill copyWith({
    bool? proficient,
  }) {
    return Skill(
      index: index,
      name: name,
      description: description,
      abilityScore: abilityScore,
      proficient: proficient ?? this.proficient
    );
  }
}