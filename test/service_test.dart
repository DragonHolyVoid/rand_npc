import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'package:rand_npc/engine/services/character_generation_service.dart';
import 'package:rand_npc/engine/services/character_builder_service.dart';
import 'package:rand_npc/engine/services/name_generation_service.dart';
import 'package:rand_npc/engine/services/dice_service.dart';

import 'package:rand_npc/engine/database/repositories/character_repo.dart';
import 'package:rand_npc/engine/database/repositories/classes_repo.dart';
import 'package:rand_npc/engine/database/repositories/species_repo.dart';

import 'package:rand_npc/engine/api/api_client.dart';
import 'package:rand_npc/engine/api/open5e_api.dart';
import 'package:rand_npc/engine/api/endpoints.dart';

void main() {

  late Open5EApi api;
  late SpeciesRepository speciesRepo;
  late ClassRepository classRepo;
  late CharacterRepository characterRepo;
  late CharacterGenerationService service;
  late CharacterBuilderService builderService;
  late DiceService diceService;

  setUpAll(() async {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;

    api = Open5EApi(ApiClient(baseUrl: Open5EEndpoints.baseUrl));

    speciesRepo = SpeciesRepository(api);
    classRepo = ClassRepository(api);
    characterRepo = CharacterRepository();
    diceService = DiceService();

    await speciesRepo.syncSpecies();
    await classRepo.syncClasses();

    print('Species count: ${await speciesRepo.countSpecies()}');
    print('Class count: ${await classRepo.countClasses()}');

    service = CharacterGenerationService(speciesRepo,classRepo,diceService);
    builderService = CharacterBuilderService(characterRepo);
  });

  

  test('Generate Character', () async {

    final character = await service.generateCharacter();

    expect(character['species_key'], isNotNull);
    expect(character['class_key'], isNotNull);
  });

  test('Random species returns a value', () async {
    
    final species = await service.getRandomSpecies();
    final count = await speciesRepo.countSpecies();

    print(count);

    expect(species, isNotNull);
    expect(species['key'], isNotNull);
  });

  test('Random class returns a value', () async {
    
    final dndClass = await service.getRandomClass();

    expect(dndClass, isNotNull);
    expect(dndClass['key'], isNotNull);
  });

  test('Stat roll remains in range', () {

    for (int i = 0; i < 1000; i++) {
      final value = diceService.roll4d6DropLowest();

      expect(value >= 3, true);
      expect(value <= 18, true);
    }
  });

  test('Ability scores generated', () {

    final stats = service.generateAbilityScores();

    print(stats);

    expect(stats.length, 6);

    expect(stats.containsKey('strength'), true);
    expect(stats.containsKey('dexterity'), true);
    expect(stats.containsKey('constitution'), true);
    expect(stats.containsKey('intelligence'), true);
    expect(stats.containsKey('wisdom'), true);
    expect(stats.containsKey('charisma'), true);
  });

  test('Ability scores fall in range', () {

    final stats = service.generateAbilityScores();

    print(stats);

    for (final score in stats.values) {
      expect(score >= 3, true);
      expect(score <= 18, true);
    }
 
  });

  test('Generate complete character', () async {
    final character = await service.generateCharacter();

    expect(character['species_key'], isNotNull);
    expect(character['class_key'], isNotNull);
    expect(character['level'],1);
  });

  test('Generated character has abilities', () async {
    final character = await service.generateCharacter();

    expect(character['strength'], isNotNull);
    expect(character['dexterity'], isNotNull);
    expect(character['constitution'], isNotNull);
    expect(character['intelligence'], isNotNull);
    expect(character['wisdom'], isNotNull);
    expect(character['charisma'], isNotNull);
  });

  test('Generate multiple characters', () async {
    final character1 = await service.generateCharacter();

    final character2 = await service.generateCharacter();

    expect(character1, isNotNull);
    expect(character2, isNotNull);
  });

  test('Generate and save character', () async {
    final character = await service.generateCharacter();

    final id = await builderService.saveCharacter(character);

    expect(id > 0, true);
  });

  test('Generate name', () {
    final service = NameGenerationService();

    final name = service.generateName();

    expect(name.isNotEmpty, true);
  });
}