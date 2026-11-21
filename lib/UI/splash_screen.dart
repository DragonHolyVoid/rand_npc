import 'package:flutter/material.dart';

import '../engine/database/repositories/character_repo.dart';
import '../engine/database/repositories/classes_repo.dart';
import '../engine/database/repositories/species_repo.dart';

import '../engine/services/character_assembly_service.dart';

import 'home_screen.dart';

class SplashScreen extends StatefulWidget {

  const SplashScreen({
    super.key,
    required this.speciesRepository,
    required this.classRepository,
    required this.characterRepository,
    required this.assemblyService,
  });

  final SpeciesRepository
      speciesRepository;

  final ClassRepository
      classRepository;

  final CharacterRepository
      characterRepository;

  final CharacterAssemblyService
      assemblyService;

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    _initialize();
  }

  Future<void> _initialize() async {
    try {
      await widget.speciesRepository.syncSpecies();
      await widget.classRepository.syncClasses();

      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => HomeScreen(
            assemblyService: widget.assemblyService,
            characterRepository: widget.characterRepository,
            speciesRepo: widget.speciesRepository,
            classRepo: widget.classRepository,
          )
        )
      );
    }
    catch (e) { print(e); }
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: 20),
            Text('Loading game data...')
          ]
        )
      )
    );
  }
}



