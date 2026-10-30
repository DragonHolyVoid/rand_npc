class CharacterSpellEntity {
  final String spellSlug;
  final String spellName;
  final int spellLevel;
  final bool prepared;

  const CharacterSpellEntity({
    required this.spellSlug,
    required this.spellName,
    required this.spellLevel,
    required this.prepared
  });
}