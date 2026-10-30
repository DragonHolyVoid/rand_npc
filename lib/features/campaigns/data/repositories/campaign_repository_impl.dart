import '../../../../core/database/app_database.dart';

import '../../domain/entities/campaign.dart' as domain;

import '../../domain/repositories/campaign_repository.dart';
import 'package:drift/drift.dart';

class CampaignRepositoryImpl implements CampaignRepository {
  final AppDatabase database;

  CampaignRepositoryImpl( this.database, );

  @override
  Future<void> createCampaign( domain.Campaign campaign ) async {
    await database.into(database.campaigns).insert(
          CampaignsCompanion.insert(
            id: campaign.id,
            name: campaign.name,
            description:  Value(campaign.description),
            createdAt: campaign.createdAt,
          ),
        );
  }

  @override
  Future<void> deleteCampaign( String campaignId, ) async {
    await (database.delete(database.campaigns)
          ..where((tbl) => tbl.id.equals(campaignId))).go();
  }

  @override
  Future<List<domain.Campaign>> getCampaigns() async {
    final rows = await database.select(database.campaigns).get();

    return rows.map((row) => domain.Campaign(
            id: row.id,
            name: row.name,
            description: row.description ?? '',
            createdAt: row.createdAt,
          )).toList();
  }

  @override
  Future<domain.Campaign?> getCampaign( String campaignId ) async {
    final row = await (database.select(database.campaigns,)
            ..where((tbl) => tbl.id.equals(campaignId))).getSingleOrNull();

    if (row == null) return null;

    return domain.Campaign(
      id: row.id,
      name: row.name,
      description: row.description ?? '',
      createdAt: row.createdAt,
    );
  }
}