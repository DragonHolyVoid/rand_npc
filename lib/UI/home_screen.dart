import 'package:flutter/material.dart';
import 'package:rand_npc/engine/database/repositories/character_repo.dart';
import 'package:rand_npc/engine/database/repositories/species_repo.dart';
import 'package:rand_npc/engine/database/repositories/classes_repo.dart';

import '../engine/services/character_assembly_service.dart';
import '../character/models/character.dart';

import 'character_list.dart';
import 'character_sheet.dart';
import 'widgets.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.assemblyService,
    required this.characterRepository,
    required this.speciesRepo,
    required this.classRepo,
  });

  final CharacterAssemblyService assemblyService;
  final CharacterRepository characterRepository;
  final SpeciesRepository speciesRepo;
  final ClassRepository classRepo;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Rand NPC',
          style: TextStyle(
            fontFamily: 'papyrus',
            fontSize: 70,
            fontWeight: FontWeight.bold,
            color: Colors.amber
          )
        )
      ),
      body: AppBackground(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(250,90),
                    textStyle: const TextStyle(fontSize: 28)
                  ),
                  onPressed: () async {

                    try {
                  
                    final Character character = await assemblyService.generateAndSaveCharacter();

                    print('Character Generated ${character.name}');
                  
                    if (!context.mounted) return;

                    print('Navigate to Sheet');

                    Navigator.push(context,
                    MaterialPageRoute(
                      builder: (_) => CharacterSheet(
                        character: character,
                        characterRepo: characterRepository,
                        speciesRepo: speciesRepo,
                        classRepo: classRepo),
                    ));}
                    catch (e, stack) {
                      print('Error');
                      print(e);
                      print(stack);
                    }
                  },

                  child: const Text('Generate Random Character'),
                ),
                
                const SizedBox(height: 16),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(250,90),
                    textStyle: TextStyle(fontSize: 28)
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => CharacterList(
                          repo: characterRepository,
                          classRepo: classRepo,
                          speciesRepo: speciesRepo),
                      )
                    );
                  },

                  child: const Text('View Characters')
                )
              ]
            )
          ),
        ),
      )
    );
  }
}