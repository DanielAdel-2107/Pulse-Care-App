import 'package:flutter/material.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:pulse_care/core/utilies/sizes/sized_config.dart';
import 'package:pulse_care/core/utilies/styles/app_text_styles.dart';

class RiskPercentage extends StatelessWidget {
  const RiskPercentage({
    super.key,
    required this.riskPercentage,
    required this.riskLevel,
  });

  final double? riskPercentage;
  final String? riskLevel;
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          CircularPercentIndicator(
            radius: SizeConfig.width * 0.18,
            lineWidth: SizeConfig.width * 0.02,
            percent: ((riskPercentage ?? 0) / 100).clamp(0.0, 1.0),
            center: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('${(riskPercentage ?? 0).toStringAsFixed(1)}%',
                    style: AppTextStyles.title28WhiteColorW500),
                SizedBox(height: SizeConfig.width * 0.005),
                Text(riskLevel ?? 'N/A',
                    style: AppTextStyles.title16White70W500),
              ],
            ),
            progressColor: Colors.white,
            backgroundColor: Colors.white30,
            circularStrokeCap: CircularStrokeCap.round,
          ),
        ],
      ),
    );
  }
}
