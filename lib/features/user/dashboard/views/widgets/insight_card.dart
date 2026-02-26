import 'package:flutter/material.dart';
import 'package:pulse_care/core/utilies/colors/app_colors.dart';
import 'package:pulse_care/core/utilies/sizes/sized_config.dart';
import 'package:pulse_care/core/utilies/styles/app_text_styles.dart';

class InsightCard extends StatelessWidget {
  const InsightCard({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
  });
  final IconData icon;
  final String title;
  final String value;
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.symmetric(
          vertical: SizeConfig.height * 0.02,
          horizontal: SizeConfig.width * 0.03,
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.kPrimaryColor.withOpacity(0.2)),
        ),
        child: Column(
          children: [
            Icon(icon, color: AppColors.kPrimaryColor),
            SizedBox(height: SizeConfig.height * 0.01),
            Text(value, style: AppTextStyles.title14Black87Bold),
            SizedBox(height: SizeConfig.height * 0.005),
            Text(title, style: AppTextStyles.title12BlackColor54),
          ],
        ),
      ),
    );
  }
}
