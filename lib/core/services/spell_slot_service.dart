import '../../features/characters/domain/spell_slots.dart';

class SpellSlotService {
  SpellSlots slotsForLevel(String className, int level) {
    switch (className.toLowerCase()) {
       case 'wizard':
       case 'cleric':
       case 'druid':
       case 'sorcerer':
       case 'bard':
        return wizardSlots(level);

      default:
        return const SpellSlots(
          firstLevel: 0,
          secondLevel: 0,
          thirdLevel: 0,
          fourthLevel: 0,
          fifthLevel: 0,
          sixthLevel: 0,
          seventhLevel: 0,
          eighthLevel: 0,
          ninthLevel: 0,
        );
    }
  }

  SpellSlots wizardSlots(int level)
  {
    if (level == 1) {
      return const SpellSlots(
        firstLevel: 2,
        secondLevel: 0,
        thirdLevel: 0,
        fourthLevel: 0,
        fifthLevel: 0,
        sixthLevel: 0,
        seventhLevel: 0,
        eighthLevel: 0,
        ninthLevel: 0,
      );
    }
    if (level == 2) {
      return const SpellSlots(
        firstLevel: 3,
        secondLevel: 0,
        thirdLevel: 0,
        fourthLevel: 0,
        fifthLevel: 0,
        sixthLevel: 0,
        seventhLevel: 0,
        eighthLevel: 0,
        ninthLevel: 0,
      );
    }

    return const SpellSlots(
      firstLevel: 4,
      secondLevel: 2,
      thirdLevel: 0,
      fourthLevel: 0,
      fifthLevel: 0,
      sixthLevel: 0,
      seventhLevel: 0,
      eighthLevel: 0,
      ninthLevel: 0,
    );
  }
}