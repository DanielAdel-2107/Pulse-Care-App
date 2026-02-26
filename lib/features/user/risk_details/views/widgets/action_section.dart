import 'package:flutter/material.dart';
import 'package:pulse_care/features/user/risk_details/views/widgets/action_tile.dart';
import 'package:pulse_care/features/user/risk_details/views/widgets/custom_card.dart';

class ActionSection extends StatelessWidget {
  const ActionSection();

  @override
  Widget build(BuildContext context) {
    return CustomCard(
      padding: const EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 16,
      ),
      title: 'What to do next',
      child: Column(
        children: const [
          ActionTile('Walk at least 20 minutes today'),
          ActionTile('Check ECG once daily'),
          ActionTile('Manage stress levels'),
        ],
      ),
    );
  }
}

