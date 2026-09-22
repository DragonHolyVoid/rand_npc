class Spellcasting {
  final String? spellcastingAbility;

  Spellcasting({
    this.spellcastingAbility,
  });

  factory Spellcasting.fromJson(
    Map<String, dynamic> json,
  ) {
    return Spellcasting(
      spellcastingAbility: json['spellcasting_ability']?['name'],
    );
  }
}