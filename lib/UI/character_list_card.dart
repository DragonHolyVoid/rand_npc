import 'package:flutter/material.dart';

import '../character/models/character.dart';

class CharacterListCard extends StatelessWidget {
  const CharacterListCard({
    super.key,
    required this.character,
    required this.speciesName,
    required this.className,
    required this.onTap
  });

  final Character character;
  final String speciesName;
  final String className;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 6
      ),
      child: ListTile(
        leading: const CircleAvatar(
          child: Icon(Icons.person)
        ),
        title: Text(character.name),
        subtitle: Text( 'Level ${character.level} $className\n$speciesName'),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap
      )
    );
  }
}