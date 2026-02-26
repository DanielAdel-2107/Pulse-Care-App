import 'package:flutter/material.dart';
import 'package:pulse_care/features/user/risk_details/views/widgets/custom_card.dart';
import 'package:pulse_care/features/user/risk_details/views/widgets/why_tile.dart';

class WhySection extends StatelessWidget {
  const WhySection();

  @override
  Widget build(BuildContext context) {
    return CustomCard(
      title: 'Why your risk is low',
      child: Column(
        children: [
          WhyTile(Icons.directions_walk, 'Daily walking'),
          WhyTile(Icons.monitor_heart, 'Stable ECG readings'),
          WhyTile(Icons.smoke_free, 'Non-smoking lifestyle'),
        ],
      ),
    );
  }
}

