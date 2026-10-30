import 'package:flutter/material.dart';

import '../../../../core/database/app_database.dart';

import '../../../characters/data/repositories/character_repositories_impl.dart';
import '../../../characters/domain/character.dart'
    as domain;

class CampaignDetailScreen
    extends StatefulWidget {
  final String campaignId;

  final String campaignName;

  const CampaignDetailScreen({
    super.key,
    required this.campaignId,
    required this.campaignName,
  });

  @override
  State<CampaignDetailScreen> createState() => _CampaignDetailScreenState();
}

class _CampaignDetailScreenState extends State<CampaignDetailScreen> {
  
  late final CharacterRepositoryImpl repository;

  List<domain.Character> characters = [];

  bool isLoading = true;

  @override
  void initState() {
    super.initState();

    repository = CharacterRepositoryImpl( AppDatabase() );

    loadCharacters();
  }

  Future<void> loadCharacters() async {
    final loaded = await repository.getCharactersByCampaign(widget.campaignId);

    setState(() {
      characters = loaded;
      isLoading = false;
    });
  }

  @override
  Widget build( BuildContext context ) {
    return Scaffold( appBar: AppBar(
      title: Text( widget.campaignName)),
      body: isLoading ? const Center(
        child: CircularProgressIndicator()) : ListView.builder(
          itemCount: characters.length,
            itemBuilder: (context, index) {
              final character = characters[index];

              return ListTile(
                title: Text( character.name ),
                subtitle: Text( '${character.race} ' '${character.characterClass}' ),
              );
            },
        ),
    );
  }
}