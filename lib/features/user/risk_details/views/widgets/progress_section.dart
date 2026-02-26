import 'package:flutter/material.dart';
import 'package:pulse_care/features/user/risk_details/views/widgets/custom_card.dart';
import 'package:pulse_care/features/user/risk_details/views/widgets/progress_item.dart';

class ProgressSection extends StatelessWidget {
  const ProgressSection();

  @override
  Widget build(BuildContext context) {
    return CustomCard(
      title: 'Weekly Progress',
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          ProgressItem('Last Week', '31%', false),
          Icon(Icons.arrow_forward, color: Colors.grey, size: 24),
          ProgressItem('This Week', '24%', true),
        ],
      ),
    );
  }
}
