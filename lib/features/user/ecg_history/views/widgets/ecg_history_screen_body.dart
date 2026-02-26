import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pulse_care/core/constants/app_constants.dart';
import 'package:pulse_care/core/utilies/sizes/sized_config.dart';
import 'package:pulse_care/features/user/dashboard/views/widgets/custom_failure_message.dart';
import 'package:pulse_care/features/user/dashboard/views/widgets/custom_loading_animation_widget.dart';
import 'package:pulse_care/features/user/ecg_history/view_models/cubit/filter_ecg_records_cubit.dart';
import 'package:pulse_care/features/user/ecg_history/views/widgets/empty_state.dart';
import 'package:pulse_care/features/user/ecg_history/views/widgets/filter_row.dart';
import 'package:pulse_care/features/user/ecg_history/views/widgets/record_card.dart';
import 'package:pulse_care/features/user/home/views/widgets/custom_header.dart';


class EcgHistoryScreenBody extends StatelessWidget {
  const EcgHistoryScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: SizeConfig.width * 0.03,
          vertical: SizeConfig.height * 0.02,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const CustomHeader(
              title: 'ECG History',
              subtitle: 'All your recorded sessions',
              icon: Icons.history,
            ),
            FilterRow(
              filters: AppConstants.ecgFilters,
            ),
            SizedBox(height: SizeConfig.height * 0.02),
            Expanded(
              child: BlocBuilder<FilterEcgRecordsCubit, FilterEcgRecordsState>(
                  builder: (context, state) {
                if (state is FilterEcgRecordsLoading) {
                  return const CustomLoadingAnimationWidget();
                } else if (state is FilterEcgRecordsFailure) {
                  return CustomFailureMesage(errorMessage: state.message);
                }
                final cubit = context.read<FilterEcgRecordsCubit>();
                return cubit.visibleRecords.isEmpty
                    ? EmptyState()
                    : ListView.separated(
                        itemCount: cubit.visibleRecords.length,
                        separatorBuilder: (_, __) =>
                            SizedBox(height: SizeConfig.height * 0.02),
                        itemBuilder: (context, index) {
                          final record = cubit.visibleRecords[index];
                          return RecordCard(record: record, number: index + 1);
                        },
                      );
              }),
            )
          ],
        ),
      ),
    );
  }
}
