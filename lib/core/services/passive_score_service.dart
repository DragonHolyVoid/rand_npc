import '../../features/characters/domain/ability_scores.dart';
import '../../features/characters/domain/passive_scores.dart';

class PassiveScoreService {
  PassiveScores generatePassiveScores({
    required AbilityScores abilities,
    required int proficiencyBonus,
    required String characterClass
  }) {
    int perception = abilities.wisdomModifier;
    int investigation = abilities.intelligenceModifier;
    int insight = abilities.wisdomModifier;

    switch(characterClass.toLowerCase()) {
      case 'cleric': insight += proficiencyBonus;
        break;
      case 'wizard': investigation += proficiencyBonus;
        break;
      case 'rogue': investigation += proficiencyBonus;
        break;
    }

    return PassiveScores(
      perception: 10 + perception,
      investigation: 10 + investigation,
      insight: 10 + insight,
    );
  }
}