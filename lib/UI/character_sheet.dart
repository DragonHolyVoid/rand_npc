import 'package:flutter/material.dart';
import 'package:rand_npc/engine/database/repositories/character_repo.dart';
import 'package:rand_npc/engine/database/repositories/species_repo.dart';
import 'package:rand_npc/engine/database/repositories/classes_repo.dart';
import '../character/models/character.dart';
import '../character/models/species.dart';
import '../character/models/character_class.dart';
import 'character_editor.dart';

class CharacterSheet extends StatefulWidget {

  const CharacterSheet({
    super.key,
    required this.character,
    required this.characterRepo,
    required this.speciesRepo,
    required this.classRepo,
  });

  final Character character;
  final CharacterRepository characterRepo;
  final SpeciesRepository speciesRepo;
  final ClassRepository classRepo;

  @override
  State<CharacterSheet> createState() => _CharacterSheetState();
}

class _CharacterSheetState extends State<CharacterSheet> {

  Species? _species;
  CharacterClass? _dndClass;

  @override
  void initState() {
    super.initState();

    _loadReferences();
  }

  Future<void> _loadReferences() async {
    _species = await widget.speciesRepo.getSpeciesByKey(widget.character.speciesKey);
    _dndClass = await widget.classRepo.getClassByKey(widget.character.classKey);

    if (mounted) {setState(() {});}
  }

  @override
  Widget build( BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.character.name),

        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => CharacterEditor(character:widget.character))
              );
            }
          ),

          IconButton(
            icon: const Icon(Icons.delete),
            onPressed: () async {
              final shouldDelete = await showDialog<bool>(
                context: context,
                builder: (context) {
                  return AlertDialog(
                    title: const Text('Delete Character'),
                    content: Text('Delete ${widget.character.name}?'),
                    actions: [
                      TextButton(
                        onPressed: () { Navigator.pop(context, false); },
                        child: const Text('Cancel')
                      ),

                      ElevatedButton(
                        onPressed: () { Navigator.pop(context, true); },
                        child: const Text('Delete'),
                      )
                    ]
                  );
                }
              );

              if (shouldDelete != true) return;
              if (widget.character.id == null) return;

              await widget.characterRepo.deleteCharacter(widget.character.id!);
              if (!context.mounted) return;

              Navigator.pop(context, true);
            },
          )
        ]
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
              widget.character.name,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold
              )
            ),

            const SizedBox(height: 8),

            Text('Species: ${_species?.displayName ?? widget.character.speciesKey}'),

            Text('Class: ${_dndClass?.displayName ?? widget.character.classKey}'),

            Text('Level: ${widget.character.level}'),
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
                    Text('${widget.character.currentHp}/${widget.character.maxHp}',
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
                    Text('+${widget.character.proficiencyBonus}',
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold
                      )
                    )
                  ],
                ),

                const SizedBox(height: 16),

                Text('Passive Perception: ${widget.character.passivePerception}')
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
        _abilityCard('STR',widget.character.strength,widget.character.strMod),
        _abilityCard('DEX',widget.character.dexterity,widget.character.dexMod),
        _abilityCard('CON',widget.character.constitution,widget.character.conMod),
        _abilityCard('INT',widget.character.intelligence,widget.character.intMod),
        _abilityCard('WIS',widget.character.wisdom,widget.character.wisMod),
        _abilityCard('CHA',widget.character.charisma,widget.character.chaMod),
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