import 'dart:math';
import '../database/repositories/species_repo.dart';
import '../database/repositories/classes_repo.dart';
import '../services/dice_service.dart';
import '../../character/models/species.dart';
import '../../character/models/character_class.dart';
import '../../character/models/character.dart';

class CharacterGenerationService{
  CharacterGenerationService(
    this._speciesRepository,
    this._classRepository,
    this._diceService
  );

  final SpeciesRepository _speciesRepository;
  final ClassRepository _classRepository;
  final DiceService _diceService;

  final Random _random = Random();

  Future<Species> getRandomSpecies() async {
    final species = await _speciesRepository.getAllSpecies();

    return species[_random.nextInt(species.length)];
  }

  Future<CharacterClass> getRandomClass() async {
    final classes = await _classRepository.getAllClasses();

    return classes[_random.nextInt(classes.length)];
  }

  Map<String,int> generateAbilityScores() {
    return {
      'strength': _diceService.roll4d6DropLowest(),
      'dexterity': _diceService.roll4d6DropLowest(),
      'constitution': _diceService.roll4d6DropLowest(),
      'intelligence': _diceService.roll4d6DropLowest(),
      'wisdom': _diceService.roll4d6DropLowest(),
      'charisma': _diceService.roll4d6DropLowest(),
    };
  }

  Future<Map<String,dynamic>> generateCharacter() async {
    final species = await getRandomSpecies();
    final dndClass = await getRandomClass();
    final abilities = generateAbilityScores();

    return {
      'name': 'Generate Character',
      'species_key': species.key,
      'class_key': dndClass.key,
      'level': 1,
      ...abilities
    };
  }
}