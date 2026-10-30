import 'package:flutter/material.dart';

class AddNoteDialog extends StatefulWidget {
  const AddNoteDialog({ super.key });

  @override
  State<AddNoteDialog> createState() => _AddNoteDialogState();
}

class _AddNoteDialogState extends State<AddNoteDialog> {
  final titleController = TextEditingController();

  final contentController = TextEditingController();

  @override
  Widget build( BuildContext context ) {
    return AlertDialog(
      title: const Text( 'New Note' ),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [ TextField(
              controller: titleController,
              decoration: const InputDecoration(
                labelText: 'Title',
              ),
            ),

            const SizedBox( height: 16 ),

            TextField(
              controller: contentController,
              maxLines: 8,
              decoration: const InputDecoration(
                labelText: 'Content',
              ),
            ),
          ],
        ),
      ),
      actions: [ TextButton(
          onPressed: () { Navigator.pop( context ); },
          child: const Text( 'Cancel' ),
        ),

        ElevatedButton(
          onPressed: () { Navigator.pop(
              context,
              {
                'title': titleController.text,
                'content': contentController.text,
              },
            );
          },
          child: const Text( 'Save' ),
        ),
      ],
    );
  }
}