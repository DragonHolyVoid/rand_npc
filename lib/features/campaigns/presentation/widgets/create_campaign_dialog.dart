import 'package:flutter/material.dart';

class CreateCampaignDialog extends StatefulWidget {
  const CreateCampaignDialog({ super.key });

  @override
  State<CreateCampaignDialog> createState() => _CreateCampaignDialogState();
}

class _CreateCampaignDialogState extends State<CreateCampaignDialog> {
  final nameController = TextEditingController();

  final descriptionController = TextEditingController();

  @override
  Widget build( BuildContext context ) {
    return AlertDialog(
      title: const Text( 'Create Campaign' ),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [ TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: 'Campaign Name'
              ),
            ),

            const SizedBox( height: 16 ),

            TextField(
              controller: descriptionController,
              maxLines: 4,
              decoration: const InputDecoration(
                labelText: 'Description',
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () {Navigator.pop(context);},
          child: const Text('Cancel'),
        ),

        ElevatedButton(
          onPressed: () {Navigator.pop(context,
              {
                'name': nameController.text,
                'description': descriptionController.text,
              },
            );
          },
          child: const Text('Create'),
        ),
      ],
    );
  }
}
