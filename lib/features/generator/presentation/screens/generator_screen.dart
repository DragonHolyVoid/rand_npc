import 'package:flutter/material.dart';

import '../../../../core/database/app_database.dart';

import '../../../../core/network/dio_client.dart';
import '../../../../core/network/open5e_client.dart';

import '../../../../core/services/character_generator_service.dart';

import '../../../characters/domain/character.dart' as domain;

import '../../../compendium/data/datasources/open5e_remote_datasources.dart';
import '../../../compendium/data/datasources/pagination_service.dart';

import '../../../compendium/data/repositories/compendium_repository_impl.dart';
import '../../../characters/data/repositories/character_repositories_impl.dart';

import '../../../characters/presentation/screens/characters_screen.dart';
import '../../../campaigns/presentation/screens/campaigns_screen.dart';

class GeneratorScreen extends StatefulWidget {
  const GeneratorScreen({ super.key });
  
  @override
  State<GeneratorScreen> createState() => _GeneratorScreenState();
}

class _GeneratorScreenState extends State<GeneratorScreen> {
  domain.Character? character;

  late final CharacterGeneratorService generator;
  
  late final CharacterRepositoryImpl characterRepository;

  bool isLoading = false;

  String? errorMessage;

  @override
  void initState() {
    super.initState();

    final database = AppDatabase();

    characterRepository = CharacterRepositoryImpl(database);

    final dio = DioClient();

    final open5e = Open5eClient( dio.dio );

    final pagination = PaginationService( open5e );

    final datasource = Open5eRemoteDatasourceImpl( pagination );

    final repository = CompendiumRepositoryImpl( remoteDatasource: datasource, database: database );

    generator = CharacterGeneratorService( repository );
  }

  Future<void> generateCharacter() async {
    try {
      setState(() {
        isLoading = true;
        errorMessage = null;
      });

      final generated = await generator.generateCharacter();

      setState(() { character = generated; }); 
    }
    catch (e) { setState(() { errorMessage = 'Character generation failed.\n$e'; }); }
    finally { setState(() { isLoading = false; }); }
  }

  Future<void> saveCharacter() async {
    if (character == null) return;

    try { 
      await characterRepository.saveCharacter( character! );

      if (!mounted) return; 

      ScaffoldMessenger.of(context).showSnackBar( const SnackBar(
        content: Text( 'Character Saved' )
      ));
    }
    catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text( 'Save Failed: $e'),
      ),);
    }
  }

  @override
  Widget build( BuildContext context ) {
    return Scaffold(
      appBar: AppBar(
        title: const Text( 'Character Generator' ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: _buildContent(),
      ),
    );
  }

  Widget _buildContent() {
    if (isLoading) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    if (errorMessage != null) {
      return Center(
        child: Text( errorMessage!,
          textAlign: TextAlign.center,
        ),
      );
    }

    if (character == null) {
      return Center(
        child: ElevatedButton(
          onPressed: generateCharacter,
          child: const Text( 'Generate Character' ),
        ),
      );
    }

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [ Text( character!.name,
            style: Theme.of(context).textTheme.headlineMedium,
          ),

          const SizedBox(height: 24),

          Text('Race: ${character!.race}'),
          Text('Class: ${character!.characterClass}'),
          Text('Background: ${character!.background}'),
          Text('Level: ${character!.level}'),
          Text('HP: ${character!.currentHp}/${character!.maxHp}'),

          const SizedBox(height: 24),

          const Text('Ability Scores',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 12),

          // Ability Scores
          Text('STR: ${character!.abilities.strength}'),
          Text('DEX: ${character!.abilities.dexterity}'),
          Text('CON: ${character!.abilities.constitution}'),
          Text('INT: ${character!.abilities.intelligence}'),
          Text('WIS: ${character!.abilities.wisdom}'),
          Text('CHA: ${character!.abilities.charisma}'),

          const SizedBox( height: 32 ),

          ElevatedButton(
            onPressed: generateCharacter,
            child: const Text( 'Generate New Character' ),
          ),

          const SizedBox(height: 16),

          ElevatedButton(
            onPressed: character == null ? null : saveCharacter,
            child: const Text( 'Save Character')
          ),

          const SizedBox(height: 16),

          ElevatedButton(
            onPressed: () {Navigator.push(context, MaterialPageRoute(
              builder: (_) => const CharactersScreen(),
            ));},
            child: const Text( 'View Saved Characters')
          ),

          const SizedBox(height: 16),

          ElevatedButton(
            onPressed: () {Navigator.push(context, MaterialPageRoute(
              builder: (_) => const CampaignsScreen(),
            ));},
            child: const Text( 'Campaigns')
          ),
        ],
      ),
    );
  }
}