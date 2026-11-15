import 'package:flutter/material.dart';
import '../character/models/character.dart';

class CharacterSheet extends StatelessWidget {

  const CharacterSheet({
    super.key,
    required this.character
  });

  final Character character;

  @override
  Widget build( BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(character.name),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(),

            const SizedBox(height: 24),

            _buildSummary(),

            const SizedBox(height: 24),

            _buildAbilities(),
          ]))
    );
  }

  Widget _buildHeader() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              character.name,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold
              )
            ),

            const SizedBox(height: 8),

            Text('Species: ${character.speciesKey}'),

            Text('Class: ${character.classKey}'),

            Text('Level: ${character.level}'),
          ]
        )
      )
    );
  }

  Widget _buildSummary() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Column(
                  children: [
                    const Text('HP'),
                    Text('${character.currentHp}/${character.maxHp}',
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold
                      )
                    )
                  ],
                ),

                Column(
                  children: [
                    const Text('Prof'),
                    Text('+${character.proficiencyBonus}',
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold
                      )
                    )
                  ],
                ),

                const SizedBox(height: 16),

                Text('Passive Perception: ${character.passivePerception}')
              ]
            )
          ],
        )
      ),
    );
  }

  Widget _buildAbilities() {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        _abilityCard('STR',character.strength,character.strMod),
        _abilityCard('DEX',character.dexterity,character.dexMod),
        _abilityCard('CON',character.constitution,character.conMod),
        _abilityCard('INT',character.intelligence,character.intMod),
        _abilityCard('WIS',character.wisdom,character.wisMod),
        _abilityCard('CHA',character.charisma,character.chaMod),
      ]);
  }

  Widget _abilityCard(String ability, int score, int mod) {
    final modText = mod >= 0 ? '+$mod' : '$mod';

    return SizedBox(
      width: 100,
      child: Card(
        child: Padding(
          padding: EdgeInsets.all(12),
          child: Column(
            children: [
              Text(ability,
                style: const TextStyle(fontWeight: FontWeight.bold)),
              
              const SizedBox(height: 8),

              Text(modText,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold)
                ),

              const SizedBox(height: 4),

              Text('$score')
            ]
          )
        ),
      )
    );
  }
}