class AbilityScores {
  final int strength;
  final int dexterity;
  final int constitution;
  final int intelligence;
  final int wisdom;
  final int charisma;

  const AbilityScores({
    required this.strength,
    required this.dexterity,
    required this.constitution,
    required this.intelligence,
    required this.wisdom,
    required this.charisma,
  });

  int modifier(int score) { return ((score - 10) ~/ 2); }

  int get strengthModifier => modifier(strength);
  int get dexterityModifier => modifier(dexterity);
  int get constitutionModifier => modifier(constitution);
  int get intelligenceModifier => modifier(intelligence);
  int get wisdomModifier => modifier(wisdom);
  int get charismaModifier => modifier(charisma);

  AbilityScores copyWith({
    int? strength,
    int? dexterity,
    int? constitution,
    int? intelligence,
    int? wisdom,
    int? charisma,
  }) {
    return AbilityScores(
      strength: strength ?? this.strength,
      dexterity: dexterity ?? this.dexterity,
      constitution: constitution ?? this.constitution,
      intelligence: intelligence ?? this.intelligence,
      wisdom: wisdom ?? this.wisdom,
      charisma: charisma ?? this.charisma
    );
  }
}