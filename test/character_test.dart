import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'package:rand_npc/character/models/character.dart';
import 'package:rand_npc/engine/services/character_generation_service.dart';
import 'package:rand_npc/engine/services/name_generation_service.dart';
import 'package:rand_npc/engine/services/dice_service.dart';
import 'package:rand_npc/engine/services/character_assembly_service.dart';
import 'package:rand_npc/engine/services/character_optimize_service.dart';
import 'package:rand_npc/engine/services/hit_points_service.dart';

import 'package:rand_npc/engine/database/repositories/character_repo.dart';
import 'package:rand_npc/engine/database/repositories/classes_repo.dart';
import 'package:rand_npc/engine/database/repositories/species_repo.dart';

import 'package:rand_npc/engine/api/api_client.dart';
import 'package:rand_npc/engine/api/open5e_api.dart';
import 'package:rand_npc/engine/api/endpoints.dart';


void main() {
  late Character character;
  late Open5EApi api;

  late SpeciesRepository speciesRepo;
  late ClassRepository classRepo;
  late CharacterRepository characterRepo;

  late DiceService diceService;

  late NameGenerationService nameService;

  late CharacterGenerationService generationService;

  late CharacterOptimizerService optimizerService;

  late HitPointsService hitPointService;

  late CharacterAssemblyService assemblyService;

  setUp(() async {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;

    character = Character(
      id: 1,
      name: 'Thorin',
      speciesKey: 'dwarf',
      classKey: 'fighter',
      level: 5,

      strength: 16,
      dexterity: 12,
      constitution: 14,
      intelligence: 10,
      wisdom: 13,
      charisma: 8,

      currentHp: 38,
      maxHp: 38
    );

    api = Open5EApi(ApiClient(baseUrl: Open5EEndpoints.baseUrl));

    speciesRepo = SpeciesRepository(api);
    classRepo = ClassRepository(api);
    characterRepo = CharacterRepository();
    diceService = DiceService();

    await speciesRepo.syncSpecies();
    await classRepo.syncClasses();

    nameService = NameGenerationService();
    generationService = CharacterGenerationService(speciesRepo,classRepo,diceService);
    optimizerService = CharacterOptimizerService();
    hitPointService = HitPointsService();
    assemblyService = CharacterAssemblyService(generationService, optimizerService, hitPointService, nameService, diceService, characterRepo);
  });

  test('Strength modifier calculated', () { expect(character.strMod, 3); });

  test('Constitution modifier calculated', () { expect(character.conMod, 2); });

  test('Proficiency bonus calculated', () { expect(character.proficiencyBonus, 3); });

  test('Passive perception calculated', () { expect(character.passivePerception, 11); });

  test('Build a complete character', () async {
    final character = await assemblyService.buildCharacter();

    expect(character.name.isNotEmpty, isTrue);
    expect(character.speciesKey.isNotEmpty, isTrue);
    expect(character.classKey.isNotEmpty, isTrue);
    expect(character.maxHp > 0, isTrue);
    expect(character.level, 1);
  });

  test('Save Character', () async {
    final character = await assemblyService.buildCharacter();

    final id = await assemblyService.saveCharacter(character);

    expect(id > 0, isTrue);
  });

  test('Generate and Save Character', () async {
    final character = await assemblyService.generateAndSaveCharacter();

    expect(character.name.isNotEmpty, isTrue);
    expect(character.maxHp > 0, isTrue);
  });

  test('Generate and Save adds record', () async {
    final before = await characterRepo.countCharacters();

    await assemblyService.generateAndSaveCharacter();

    final after = await characterRepo.countCharacters();

    expect(after, before + 1);
  });

  test('Load Saved Character', () async {
    final character = await assemblyService.buildCharacter();
    final id = await assemblyService.saveCharacter(character);
    final loaded = await characterRepo.getCharacterById(id);

    expect(loaded, isNotNull);
  });
}