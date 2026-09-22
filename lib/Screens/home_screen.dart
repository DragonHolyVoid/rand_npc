import 'package:flutter/material.dart';
import '../Models/character.dart';
import '../services/generator.dart';
import 'character_view.dart';

class HomePage extends StatelessWidget {
    const HomePage({super.key});

    @override
    Widget build(BuildContext context) {
        return Scaffold(
            appBar: AppBar( title: const Text('Rand NPC')),
            body: const Center(child: Text('Generate A Character')),
            floatingActionButton: FloatingActionButton(
                onPressed: () async {
                    final Character character = await CharacterGenerator.generate();

                    if (!context.mounted) return;

                    Navigator.push( context, MaterialPageRoute(
                        builder: (_) => CharacterSheetPage(character: character,)
                    ));
                },
                child: const Icon( Icons.casino,)),);

    }
}