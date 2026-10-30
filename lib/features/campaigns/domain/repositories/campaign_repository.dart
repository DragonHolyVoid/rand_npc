import '../entities/campaign.dart';

abstract class CampaignRepository {
  Future<void> createCampaign( Campaign campaign );
  Future<void> deleteCampaign( String campaignId );
  Future<List<Campaign>> getCampaigns();
  Future<Campaign?> getCampaign( String campaignId );
}
