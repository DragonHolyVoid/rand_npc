import 'package:flutter/material.dart';
import '../character/models/character.dart';

class CharacterEditor extends StatefulWidget {
  const CharacterEditor({
    super.key,
    required this.character
  });

  final Character character;

  @override
  State<CharacterEditor> createState() => _CharacterEditorState();
}

class _CharacterEditorState extends State<CharacterEditor> {
  late TextEditingController _nameController;
  late TextEditingController _levelController;

  @override
  void initState() {
    super.initState();

    _nameController = TextEditingController(text: widget.character.name);
    _levelController = TextEditingController(text: widget.character.level.toString());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Character')
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(labelText: 'name')
            ),

            const SizedBox(height: 16),

            TextField(
              controller: _levelController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'level')
            ),

            const SizedBox(height: 24),

            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Save')
            )
          ]
        )
      ),
      
      );
  }
}