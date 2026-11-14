import 'dart:math';
import '../database/repositories/species_repo.dart';
import '../database/repositories/classes_repo.dart';

class CharacterGenerationService{
  CharacterGenerationService(
    this._speciesRepository,
    this._classRepository
  );

  final SpeciesRepository _speciesRepository;
  final ClassRepository _classRepository;

  final Random _random = Random();

  Future<Map<String,dynamic>> getRandomSpecies() async {
    final species = await _speciesRepository.getAllSpecies();

    return species[_random.nextInt(species.length)];
  }

  Future<Map<String,dynamic>> getRandomClass() async {
    final classes = await _classRepository.getAllClasses();

    return classes[_random.nextInt(classes.length)];
  }

  int rollStat() {
    return 
      (_random.nextInt(6) + 1) +
      (_random.nextInt(6) + 1) +
      (_random.nextInt(6) + 1);
  }

  Map<String,int> generateAbilityScores() {
    return {
      'strength': rollStat(),
      'dexterity': rollStat(),
      'constitution': rollStat(),
      'intelligence': rollStat(),
      'wisdom': rollStat(),
      'charisma': rollStat(),
    };
  }

  Future<Map<String,dynamic>> generateCharacter() async {
    final species = await getRandomSpecies();
    final dndClass = await getRandomClass();
    final abilities = generateAbilityScores();

    return {
      'name': 'Generate Character',
      'species_key': species['key'],
      'class_key': dndClass['key'],
      'level': 1,
      ...abilities
    };
  }
}