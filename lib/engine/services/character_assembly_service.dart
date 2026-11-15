import '../../character/models/character.dart';
import '../../character/models/character_class.dart';
import '../../character/models/species.dart';

import 'character_generation_service.dart';
import 'character_optimize_service.dart';
import 'hit_points_service.dart';
import 'name_generation_service.dart';
import 'dice_service.dart';
import '../database/repositories/character_repo.dart';

class CharacterAssemblyService {
  CharacterAssemblyService(
    this._generationService,
    this._optimizeService,
    this._hitPointService,
    this._nameService,
    this._diceService,
    this._characterRepo
  );

  final CharacterGenerationService _generationService;
  final CharacterOptimizerService _optimizeService;
  final HitPointsService _hitPointService;
  final NameGenerationService _nameService;
  final DiceService _diceService;
  final CharacterRepository _characterRepo;

  Future<Character> buildCharacter() async {
    final Species species = await _generationService.getRandomSpecies();
    final CharacterClass dndClass = await _generationService.getRandomClass();

    final List<int> rolledScores = [
      _diceService.roll4d6DropLowest(),
      _diceService.roll4d6DropLowest(),
      _diceService.roll4d6DropLowest(),
      _diceService.roll4d6DropLowest(),
      _diceService.roll4d6DropLowest(),
      _diceService.roll4d6DropLowest(),
    ];

    final Map<String, int> stats = _optimizeService.optimizeScores(rolledScores, dndClass);

    final int hp = _hitPointService.calculateLevelOneHP(dndClass, stats['constitution']!);

    return Character(
      name: _nameService.generateName(),
      speciesKey: species.key,
      classKey: dndClass.key,
      level: 1,
      strength: stats['strength']!,
      dexterity: stats['dexterity']!,
      constitution: stats['constitution']!,
      intelligence: stats['intelligence']!,
      wisdom: stats['wisdom']!,
      charisma: stats['charisma']!,
      currentHp: hp,
      maxHp: hp,
    );
  }

  Future<int> saveCharacter(Character character) async {
    return await _characterRepo.createCharacter(character); }

  Future<Character> generateAndSaveCharacter() async {
    final character = await buildCharacter();

    await saveCharacter(character);

    return character;
  }
}
