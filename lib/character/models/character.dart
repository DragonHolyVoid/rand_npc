class Character {
  final int? id;
  final String name;

  final String speciesKey;
  final String classKey;

  final int strength;
  final int dexterity;
  final int constitution;
  final int intelligence;
  final int wisdom;
  final int charisma;

  const Character ({
    this.id,
    required this.name,
    required this.speciesKey,
    required this.classKey,
    required this.strength,
    required this.dexterity,
    required this.constitution,
    required this.intelligence,
    required this.wisdom,
    required this.charisma
  });
}