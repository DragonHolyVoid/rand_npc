import '../../features/characters/domain/subclass_entity.dart';

class SubclassService { 
  List<SubclassEntity> subclassesForClass(String className){
    switch ( className.toLowerCase()) {
      case 'fighter': return const [
        SubclassEntity(
          name: 'Champion',
          description: 'Focuses on raw martial prowess.'
        ),
      
        SubclassEntity(
          name: 'Battle Master',
          description: 'Uses tactical maneuvers.'
        ),

        SubclassEntity(
          name: 'Eldritch Knight',
          description: 'Blends martial and arcane power.'
        ),
      ];

      case 'wizard': return const [
        SubclassEntity(
          name: 'Evocation',
          description: 'Master of destructive magic.'
        ),
      
        SubclassEntity(
          name: 'Illusion',
          description: 'Manipulates perception.'
        ),

        SubclassEntity(
          name: 'Necromancy',
          description: 'Commands life and death.'
        ),
      ];

      case 'rogue': return const [
        SubclassEntity(
          name: 'Thief',
          description: 'Expert burglar and infiltrator.'
        ),
      
        SubclassEntity(
          name: 'Assassin',
          description: 'Master of stealth kills.'
        ),

        SubclassEntity(
          name: 'Arcane Trickster',
          description: 'Rogue with magical talents.'
        ),
      ];

      default: return const [];
    }
  }

  SubclassEntity? generateSubclass(String className) {
    final subclasses = subclassesForClass(className);

    if (subclasses.isEmpty) return null;

    return subclasses.first;
  }
}

