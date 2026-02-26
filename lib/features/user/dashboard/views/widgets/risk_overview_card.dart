import 'package:flutter/material.dart';
import 'package:pulse_care/core/helper/time_ago.dart';
import 'package:pulse_care/core/utilies/colors/app_colors.dart';
import 'package:pulse_care/core/utilies/sizes/sized_config.dart';
import 'package:pulse_care/core/utilies/styles/app_text_styles.dart';
import 'package:pulse_care/features/user/dashboard/models/ecg_sample_model.dart';
import 'package:pulse_care/features/user/dashboard/views/widgets/risk_percentage.dart';

class RiskOverviewCard extends StatelessWidget {
  const RiskOverviewCard({super.key, required this.ecgRecord});
  final EcgRecordModel ecgRecord;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: SizeConfig.width * 0.05,
        vertical: SizeConfig.height * 0.018,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          colors: [
            AppColors.kPrimaryColor,
            AppColors.kSecondaryColor,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.kPrimaryColor.withOpacity(0.2),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Risk Overview',
                  style: AppTextStyles.title18WhiteBold,
                ),
                Text(
                  'Last updated: ${timeAgo(ecgRecord.createdAt)}',
                  style: AppTextStyles.title14White70,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          RiskPercentage(
              riskPercentage: ecgRecord.riskPercentage,
              riskLevel: ecgRecord.riskLevel),
        ],
      ),
    );
  }
}
