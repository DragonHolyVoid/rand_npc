import '../../features/characters/domain/saving_throws.dart';
import '../../features/characters/domain/ability_scores.dart';

class SavingThrowService {
  List<SavingThrowEntity> generateSavingThrows(String characterClass, AbilityScores abilities, int proficiencyBonus) {
    bool strProf = false;
    bool dexProf = false;
    bool conProf = false;
    bool intProf = false;
    bool wisProf = false;
    bool chaProf = false;

    switch ( characterClass.toLowerCase()) {
      case 'fighter':
        strProf = true;
        conProf = true;
        break;

      case 'wizard':
        intProf = true;
        wisProf = true;
        break;
      
      case 'rogue':
        dexProf = true;
        intProf = true;
        break;

      case 'cleric':
        wisProf = true;
        chaProf = true;
        break;
    }

    return [
      SavingThrowEntity(
        ability: 'STR',
        modifier: abilities.strengthModifier + (strProf ? proficiencyBonus : 0),
        proficient: strProf,
      ),
      SavingThrowEntity(
        ability: 'DEX',
        modifier: abilities.dexterityModifier + (dexProf ? proficiencyBonus : 0),
        proficient: dexProf,
      ),
      SavingThrowEntity(
        ability: 'CON',
        modifier: abilities.constitutionModifier + (conProf ? proficiencyBonus : 0),
        proficient: conProf,
      ),
      SavingThrowEntity(
        ability: 'INT',
        modifier: abilities.intelligenceModifier + (intProf ? proficiencyBonus : 0),
        proficient: intProf,
      ),
      SavingThrowEntity(
        ability: 'WIS',
        modifier: abilities.wisdomModifier + (wisProf ? proficiencyBonus : 0),
        proficient: wisProf,
      ),
      SavingThrowEntity(
        ability: 'CHA',
        modifier: abilities.charismaModifier + (chaProf ? proficiencyBonus : 0),
        proficient: chaProf,
      ),
    ];
  }
}