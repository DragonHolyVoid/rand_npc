class Character {
  final int? id;
  final String name;

  final String speciesKey;
  final String classKey;

  final int level;

  final int strength;
  final int dexterity;
  final int constitution;
  final int intelligence;
  final int wisdom;
  final int charisma;

  final int currentHp;
  final int maxHp;

  const Character ({
    this.id,
    required this.name,
    required this.speciesKey,
    required this.classKey,
    required this.level,
    required this.strength,
    required this.dexterity,
    required this.constitution,
    required this.intelligence,
    required this.wisdom,
    required this.charisma,
    required this.currentHp,
    required this.maxHp
  });

  Map<String,dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'species_key': speciesKey,
      'class_key': classKey,
      'level': level,
      'strength': strength,
      'dexterity': dexterity,
      'constitution': constitution,
      'intelligence': intelligence,
      'wisdom': wisdom,
      'charisma': charisma,
      'current_hp': currentHp,
      'max_hp': maxHp
    };
  }

  factory Character.fromMap(Map<String,dynamic> map) {
    return Character(
      id: map['id'] as int?,
      name: map['name'] as String,
      speciesKey: map['species_key'] as String,
      classKey: map['class_key'] as String,
      level: map['level'] as int,
      strength: map['strength'] as int,
      dexterity: map['dexterity'] as int,
      constitution: map['constitution'] as int,
      intelligence: map['intelligence'] as int,
      wisdom: map['wisdom'] as int,
      charisma: map['charisma'] as int,
      currentHp: map['current_hp'] as int,
      maxHp: map['max_hp'] as int,
    );
  }

  int _modifier(int score) {
    return ((score - 10) / 2).floor(); }

  int get proficiencyBonus {
    if (level <= 4) return 2;
    if (level <= 8) return 3;
    if (level <= 12) return 4;
    if (level <= 16) return 5;

    return 6;
  }

  bool get isAlive => currentHp > 0;
  bool get isBloodies => currentHp <= (maxHp ~/ 2);

  int get strMod => _modifier(strength);
  int get dexMod => _modifier(dexterity);
  int get conMod => _modifier(constitution);
  int get intMod => _modifier(intelligence);
  int get wisMod => _modifier(wisdom);
  int get chaMod => _modifier(charisma);

  int get passivePerception { return 10 + wisMod;}

  Character copyWith({
    int? level, int? currentHp, int? maxHp, String? name }) {
      return Character(
        id: id,
        name: name ?? this.name,
        speciesKey: speciesKey,
        classKey: classKey,
        level: level ?? this.level,
        strength: strength,
        dexterity: dexterity,
        constitution: constitution,
        intelligence: intelligence,
        wisdom: wisdom,
        charisma: charisma,
        currentHp: currentHp ?? this.currentHp,
        maxHp: maxHp ?? this.maxHp
      );
  }
}