class CharacterSkillEntity {
  final String name;
  final String governingAbility;
  final int modifier;
  final bool proficient;

  const CharacterSkillEntity({
    required this.name,
    required this.governingAbility,
    required this.modifier,
    required this.proficient,
  });
}