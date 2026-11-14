import 'package:flutter_test/flutter_test.dart';

import 'package:rand_npc/character/models/character.dart';

void main() {
  late Character character;

  setUp(() {
    character = Character(
      id: 1,
      name: 'Thorin',
      speciesKey: 'dwarf',
      classKey: 'fighter',
      level: 5,

      strength: 16,
      dexterity: 12,
      constitution: 14,
      intelligence: 10,
      wisdom: 13,
      charisma: 8,

      currentHp: 38,
      maxHp: 38
    );
  });

  test('Strength modifier calculated', () { expect(character.strMod, 3); });

  test('Constitution modifier calculated', () { expect(character.conMod, 2); });

  test('Proficiency bonus calculated', () { expect(character.proficiencyBonus, 3); });

  test('Passive perception calculated', () { expect(character.passivePerception, 11); });
}