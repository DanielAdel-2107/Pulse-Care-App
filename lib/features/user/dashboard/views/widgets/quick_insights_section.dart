import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pulse_care/core/utilies/sizes/sized_config.dart';
import 'package:pulse_care/features/user/dashboard/models/ecg_sample_model.dart';
import 'package:pulse_care/features/user/dashboard/view_models/cubit/ecg_tips_cubit.dart';
import 'package:pulse_care/features/user/dashboard/views/widgets/insight_card.dart';
import 'package:pulse_care/features/user/dashboard/views/widgets/tips_for_ecg_risk.dart';

class QuickInsightsSection extends StatelessWidget {
  const QuickInsightsSection({super.key, required this.ecg});
  final EcgRecordModel ecg;
  @override
  Widget build(BuildContext context) {
    context.read<EcgTipsCubit>().fetchEcgTips(
          ecg: ecg,
        );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TipsForEcgRisk(),
        SizedBox(height: SizeConfig.height * 0.016),
        Row(
          children: [
            InsightCard(
                icon: Icons.local_fire_department,
                title: 'Calories',
                value: '520 kcal'),
            SizedBox(width: SizeConfig.width * 0.03),
            InsightCard(
                icon: Icons.directions_walk, title: 'Steps', value: '6,340'),
            SizedBox(width: SizeConfig.width * 0.03),
            InsightCard(icon: Icons.bedtime, title: 'Sleep', value: '7.2 hrs'),
          ],
        ),
        SizedBox(height: SizeConfig.height * 0.016),
        Row(
          children: [
            InsightCard(icon: Icons.water, title: 'Water', value: '1.5 L'),
            SizedBox(width: SizeConfig.width * 0.03),
            InsightCard(icon: Icons.fastfood, title: 'Protein', value: '85 g'),
            SizedBox(width: SizeConfig.width * 0.03),
            InsightCard(
                icon: Icons.run_circle, title: 'Activity', value: '40 min'),
          ],
        ),
      ],
    );
  }
}
