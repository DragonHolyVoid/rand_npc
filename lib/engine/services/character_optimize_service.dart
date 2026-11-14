import '../../character/models/character_class.dart';

class CharacterOptimizerService {
  
  Map<String,int> optimizeScores(List<int> scores, CharacterClass dndClass) {
    if (scores.length != 6) {
      throw ArgumentError('Exactly 6 ability scores are required.'); }
    
    final sortedScores = List<int>.from(scores);

    sortedScores.sort((a,b) => b.compareTo(a));

    switch(dndClass.name.toLowerCase()) {
      case 'wizard': return {
        'intelligence': sortedScores[0],
        'constitution': sortedScores[1],
        'dexterity': sortedScores[2],
        'wisdom': sortedScores[3],
        'charisma': sortedScores[4],
        'strength': sortedScores[5],
      };
      case 'fighter': return {
        'strength': sortedScores[0],
        'constitution': sortedScores[1],
        'dexterity': sortedScores[2],
        'wisdom': sortedScores[3],
        'charisma': sortedScores[4],
        'intelligence': sortedScores[5],
      };
      case 'rogue': return {
        'dexterity': sortedScores[0],
        'constitution': sortedScores[1],
        'intelligence': sortedScores[2],
        'wisdom': sortedScores[3],
        'charisma': sortedScores[4],
        'strength': sortedScores[5],
      };
      case 'cleric': return {
        'wisdom': sortedScores[0],
        'constitution': sortedScores[1],
        'strength': sortedScores[2],
        'charisma': sortedScores[3],
        'dexterity': sortedScores[4],
        'intelligence': sortedScores[5],
      };
      default: return {
        'strength': sortedScores[0],
        'dexterity': sortedScores[1],
        'constitution': sortedScores[2],
        'intelligence': sortedScores[3],
        'wisdom': sortedScores[4],
        'charisma': sortedScores[5],
      };
    }
  }
}