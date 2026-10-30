import 'package:flutter/material.dart';

import '../../../../core/database/app_database.dart';

import '../../data/repositories/character_repositories_impl.dart';

import '../../domain/character.dart'
    as domain;
import 'character_sheet.dart';

class CharactersScreen extends StatefulWidget {
  const CharactersScreen({ super.key });

  @override
  State<CharactersScreen>
      createState() => _CharactersScreenState();
}

class _CharactersScreenState extends State<CharactersScreen> {
  late final CharacterRepositoryImpl repository;

  List<domain.Character> characters = [];

  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    final database = AppDatabase();
    repository = CharacterRepositoryImpl( database );
    loadCharacters();
  }

  Future<void> loadCharacters() async {
    final loaded = await repository.getCharacters();

    setState(() {
      characters = loaded;
      isLoading = false;
    });
  }

  @override
  Widget build( BuildContext context ) {
    return Scaffold(
      appBar: AppBar(
        title: const Text( 'Saved Characters' ),
      ),
      body: buildBody(),
    );
  }

  Widget buildBody() {
    if (isLoading) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    if (characters.isEmpty) {
      return const Center(
        child: Text( 'No Saved Characters' ),
      );
    }

    return ListView.builder(
      itemCount: characters.length,

      itemBuilder: (context, index) {
        final character = characters[index];

        return Card(
          margin: const EdgeInsets.all( 8 ),
          child: ListTile(
            title: Text( character.name ),
            subtitle: Text( '${character.race} ' '${character.characterClass}\n' 'Level ${character.level}' ),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              Navigator.push(
                context, MaterialPageRoute(
                  builder: (_) => CharacterSheet(character: character),
                )
              );
            },
          ),
        );
      },
    );
  }
}