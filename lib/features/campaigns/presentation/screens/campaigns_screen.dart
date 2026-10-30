import 'package:flutter/material.dart';

import '../../../../core/database/app_database.dart';

import '../../data/repositories/campaign_repository_impl.dart';
import '../../domain/entities/campaign.dart'
    as domain;

import '../widgets/create_campaign_dialog.dart';
import 'campaign_detail_screen.dart';

class CampaignsScreen extends StatefulWidget {
  const CampaignsScreen({ super.key, });

  @override
  State<CampaignsScreen> createState() => _CampaignsScreenState();
}

class _CampaignsScreenState extends State<CampaignsScreen> {
  late final CampaignRepositoryImpl repository;

  List<domain.Campaign> campaigns = [];

  bool isLoading = true;

  @override
  void initState() {
    super.initState();

    final database = AppDatabase();

    repository = CampaignRepositoryImpl( database, );

    loadCampaigns();
  }

  Future<void> loadCampaigns() async {
    final loaded = await repository.getCampaigns();

    setState(() {
      campaigns = loaded;
      isLoading = false;
    });
  }

  Future<void> createCampaign() async {
    final result = await showDialog< Map<String, String>>(
      context: context,
      builder: (_) => const CreateCampaignDialog(),
    );

    if (result == null) return;

    final campaign = domain.Campaign(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      name: result['name'] ?? '',
      description: result['description'] ?? '',
      createdAt: DateTime.now(),
    );

    await repository.createCampaign( campaign );

    await loadCampaigns();
  }

  Future<void> deleteCampaign( String campaignId ) async {
    await repository.deleteCampaign( campaignId );

    await loadCampaigns();
  }

  @override
  Widget build( BuildContext context ) {
    return Scaffold(
      appBar: AppBar(
        title: const Text( 'Campaigns' ),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: createCampaign,
        child: const Icon( Icons.add )
      ),

      body: buildBody(),
    );
  }

  Widget buildBody() {
    if (isLoading) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    if (campaigns.isEmpty) {
      return const Center(
        child: Text( 'No Campaigns Created' )
      );
    }

    return ListView.builder(
      itemCount: campaigns.length,

      itemBuilder: (context, index) {
        final campaign = campaigns[index];

        return Card(
          child: ListTile(
            title: Text(campaign.name),

            subtitle: Text(campaign.description),

            onTap: () {
              Navigator.push(context,MaterialPageRoute(
                  builder: (_) => CampaignDetailScreen(
                      campaignId: campaign.id,
                      campaignName: campaign.name
                    )
                )
              );
            }
          ),
        );
      },
    );
  }
}