import 'package:flutter/material.dart';
import 'package:pulse_care/core/utilies/sizes/sized_config.dart';
import 'package:pulse_care/core/utilies/styles/app_text_styles.dart';

class EmptyState extends StatelessWidget {
  const EmptyState({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.search_off, size: SizeConfig.width * 0.12, color: Colors.grey[400]),
          SizedBox(height: SizeConfig.height * 0.02),
          Text('No sessions found',
              style: AppTextStyles.title18Grey700),
          SizedBox(height: SizeConfig.height * 0.01),
          Text('Try another filter', style: TextStyle(color: Colors.grey[500])),
        ],
      ),
    );
  }
}
