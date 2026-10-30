import 'package:flutter/material.dart';

import '../../domain/entities/campaign.dart'
    as domain;

class SelectCampaignDialog extends StatelessWidget {
  final List<domain.Campaign> campaigns;

  const SelectCampaignDialog({ super.key, required this.campaigns });

  @override
  Widget build( BuildContext context ) {
    return AlertDialog(
      title: const Text( 'Select Campaign' ),
      content: SizedBox(
        width: 300,
        child: ListView.builder(
          shrinkWrap: true,
          itemCount: campaigns.length,
          itemBuilder: (context, index) {
            final campaign = campaigns[index];

            return ListTile(
              title: Text( campaign.name ),
              onTap: () { Navigator.pop( context, campaign ); },
            );
          },
        ),
      ),
    );
  }
}