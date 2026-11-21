import 'package:flutter/material.dart';

import '../character/models/character.dart';
import '../engine/database/repositories/character_repo.dart';
import '../engine/database/repositories/species_repo.dart';
import '../engine/database/repositories/classes_repo.dart';
import 'character_list_card.dart';
import 'character_sheet.dart';


class CharacterList extends StatefulWidget {
  const CharacterList({
    super.key,
    required this.repo,
    required this.speciesRepo,
    required this.classRepo,
  });

  final CharacterRepository repo;
  final SpeciesRepository speciesRepo;
  final ClassRepository classRepo;

  @override
  State<CharacterList> createState() => _CharacterListState();
}

class _CharacterListState extends State<CharacterList> {
  late Future<List<Character>> _charactersFuture;

  @override
  void initState() { 
    super.initState();
    _loadCharacters();
  }

  void _loadCharacters() { _charactersFuture = widget.repo.getAllCharacters(); }

  Future<void> _openCharacter(Character character) async {
    final bool? deleted = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => CharacterSheet(
          character: character,
          characterRepo: widget.repo,
          speciesRepo: widget.speciesRepo,
          classRepo: widget.classRepo,)
      )
    );

    if (deleted == true) { setState(() {_loadCharacters();});}
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Characters')
      ),

      body: FutureBuilder<List<Character>>(
        future: _charactersFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error ${snapshot.error}'));
          }

          final characters = snapshot.data ?? [];

          if (characters.isEmpty) {
            return const Center(child: Text('No Characters Found'));
          }

          return ListView.builder(
            itemCount: characters.length,
            itemBuilder: (context, index) {
              final character = characters[index];

              return CharacterListCard(
                character: character,
                onTap: () => _openCharacter(character)
              );
            }
          );
        }
      )
    );
  }
}