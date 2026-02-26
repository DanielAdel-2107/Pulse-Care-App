import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pulse_care/core/utilies/colors/app_colors.dart';
import 'package:pulse_care/core/utilies/sizes/sized_config.dart';
import 'package:pulse_care/core/utilies/styles/app_text_styles.dart';
import 'package:pulse_care/features/user/dashboard/view_models/cubit/ecg_tips_cubit.dart';
import 'package:pulse_care/features/user/dashboard/views/widgets/custom_failure_message.dart';
import 'package:pulse_care/features/user/dashboard/views/widgets/tips_for_ecg_risk_shimmer.dart';

class TipsForEcgRisk extends StatelessWidget {
  const TipsForEcgRisk({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.kPrimaryColor.withOpacity(0.15),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      padding: EdgeInsets.symmetric(
        horizontal: SizeConfig.width * 0.04,
        vertical: SizeConfig.height * 0.02,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '💡Quick Insights',
            style: AppTextStyles.title18BlackBold,
          ),
          SizedBox(height: SizeConfig.height * 0.015),
          BlocBuilder<EcgTipsCubit, EcgTipsState>(
            builder: (context, state) {
              if (state is EcgTipsLoading) {
                return TipsForEcgRiskShimmer();
              }
              if (state is EcgTipsFailure) {
                return CustomFailureMesage(
                  errorMessage: state.errorMessage,
                );
              }
              var cubit = context.read<EcgTipsCubit>();
              return Container(
                decoration: BoxDecoration(
                  color: AppColors.kSecondaryColor.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.black.withOpacity(0.1)),
                ),
                padding: EdgeInsets.symmetric(
                  horizontal: SizeConfig.width * 0.03,
                  vertical: SizeConfig.height * 0.01,
                ),
                child: Text(
                  cubit.tips.replaceAll('%', '\n').replaceAll('"', ''),
                  style: AppTextStyles.title16PrimaryColor,
                ),
              );
            },
          )
        ],
      ),
    );
  }
}
