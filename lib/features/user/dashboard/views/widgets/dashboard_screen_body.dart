import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pulse_care/core/app_route/route_names.dart';
import 'package:pulse_care/core/utilies/colors/app_colors.dart';
import 'package:pulse_care/core/utilies/extensions/app_extensions.dart';
import 'package:pulse_care/core/utilies/sizes/sized_config.dart';
import 'package:pulse_care/core/utilies/styles/app_text_styles.dart';
import 'package:pulse_care/features/user/dashboard/view_models/cubit/ecg_history_cubit.dart';
import 'package:pulse_care/features/user/dashboard/views/widgets/custom_failure_message.dart';
import 'package:pulse_care/features/user/dashboard/views/widgets/custom_loading_animation_widget.dart';
import 'package:pulse_care/features/user/dashboard/views/widgets/ecg_status_card.dart';
import 'package:pulse_care/features/user/dashboard/views/widgets/quick_insights_section.dart';
import 'package:pulse_care/features/user/dashboard/views/widgets/risk_overview_card.dart';
import 'package:pulse_care/features/user/dashboard/views/widgets/view_ecg_history_button.dart';

class DashboardScreenBody extends StatelessWidget {
  const DashboardScreenBody({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<EcgHistoryCubit, EcgHistoryState>(
      builder: (context, state) {
        if (state is EcgHistoryLoading) {
          return CustomLoadingAnimationWidget();
        }
        if (state is EcgHistoryFailure) {
          return CustomFailureMesage(errorMessage: state.error);
        }
        var cubit = context.read<EcgHistoryCubit>();
        if (cubit.lastEcgRecord == null) {
          return _buildEmptyState(context, cubit);
        }
        return SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: SizeConfig.width * 0.03,
            vertical: SizeConfig.height * 0.02,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              GestureDetector(
                onTap: () {
                  context.pushScreen(RouteNames.riskDetailsScreen);
                },
                child: RiskOverviewCard(
                  ecgRecord: cubit.lastEcgRecord!,
                ),
              ),
              SizedBox(height: SizeConfig.height * 0.02),
              GestureDetector(
                onTap: () {
                  context.pushScreen(RouteNames.ecgDetailsScreen);
                },
                child: const ECGStatusCard(),
              ),
              SizedBox(height: SizeConfig.height * 0.03),
              QuickInsightsSection(
                ecg: cubit.lastEcgRecord!,
              ),
              SizedBox(height: SizeConfig.height * 0.03),
              ViewECGHistoryButton(
                records: cubit.ecgRecords,
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildEmptyState(BuildContext context, EcgHistoryCubit cubit) {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(
        horizontal: SizeConfig.width * 0.03,
        vertical: SizeConfig.height * 0.02,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: SizeConfig.height * 0.05),
          Center(
            child: Column(
              children: [
                Icon(
                  Icons.favorite_border,
                  size: SizeConfig.width * 0.2,
                  color: AppColors.kPrimaryColor.withValues(alpha: 0.5),
                ),
                SizedBox(height: SizeConfig.height * 0.02),
                Text(
                  'No ECG Readings Yet',
                  style: AppTextStyles.title20PrimaryColorBold,
                ),
                SizedBox(height: SizeConfig.height * 0.01),
                Text(
                  'Start your first ECG reading to see\nyour heart health insights here.',
                  style: AppTextStyles.title14Grey,
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
          SizedBox(height: SizeConfig.height * 0.05),
          GestureDetector(
            onTap: () {
              context.pushScreen(RouteNames.ecgDetailsScreen);
            },
            child: const ECGStatusCard(),
          ),
          SizedBox(height: SizeConfig.height * 0.03),
          ViewECGHistoryButton(
            records: cubit.ecgRecords,
          ),
        ],
      ),
    );
  }
}

