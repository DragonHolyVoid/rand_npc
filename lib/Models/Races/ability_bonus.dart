class AbilityScoreBonus {

  final String ability;
  final int bonus;

  AbilityScoreBonus({
    required this.ability,
    required this.bonus,
  }); 

  factory AbilityScoreBonus.fromJson(
    Map<String, dynamic> json,
  ) {
    return AbilityScoreBonus(
      ability: json['ability_score']['name'],
      bonus: json['bonus'],
    );
  }
}