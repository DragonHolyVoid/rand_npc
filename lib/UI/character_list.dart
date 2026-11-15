import 'package:flutter/material.dart';

import '../character/models/character.dart';
import '../engine/database/repositories/character_repo.dart';
import 'character_list_card.dart';


class CharacterList extends StatelessWidget {
  const CharacterList({
    super.key,
    required this.repo,
  });

  final CharacterRepository repo;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Characters'),
      ),

      body: FutureBuilder<List<Character>>(
        future: repo.getAllCharacters(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator(),);
          }

          final characters = snapshot.data ?? [];

          if (characters.isEmpty) {
            return const Center(child: Text('No Characters Found'));
          }

          return ListView.builder(
            itemCount: characters.length,
            itemBuilder: (context,index) {
              final character = characters[index];

              return CharacterListCard(character: character);
            });
        })
    );
  }
}