import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pulse_care/core/utilies/colors/app_colors.dart';
import 'package:pulse_care/core/utilies/sizes/sized_config.dart';
import 'package:pulse_care/features/user/ecg_history/view_models/cubit/filter_ecg_records_cubit.dart';

class FilterRow extends StatelessWidget {
  const FilterRow({
    super.key,
    required this.filters,
  });

  final List<String> filters;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: SizeConfig.height * 0.09,
      padding: EdgeInsets.symmetric(
        horizontal: SizeConfig.width * 0.05,
        vertical: SizeConfig.height * 0.015,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
              color: Colors.black12, blurRadius: 12, offset: Offset(0, 6)),
        ],
      ),
      child: BlocBuilder<FilterEcgRecordsCubit, FilterEcgRecordsState>(
        buildWhen: (_, current) => current is ChangeFilterByRiskLevel,
        builder: (context, state) {
          final selected =
              state is ChangeFilterByRiskLevel ? state.riskLevelIndex : 0;
          return ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: filters.length,
            separatorBuilder: (_, __) =>
                SizedBox(width: SizeConfig.width * 0.03),
            itemBuilder: (context, index) {
              final filter = filters[index];
              return GestureDetector(
                onTap: () => context
                    .read<FilterEcgRecordsCubit>()
                    .changeFilter(riskLevelIndex: index),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 280),
                  padding: EdgeInsets.symmetric(
                      horizontal: SizeConfig.width * 0.05,
                      vertical: SizeConfig.height * 0.01),
                  decoration: BoxDecoration(
                    color: selected == filters.indexOf(filter)
                        ? AppColors.kPrimaryColor.withOpacity(0.12)
                        : null,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: selected == filters.indexOf(filter)
                          ? AppColors.kPrimaryColor
                          : Colors.grey.withOpacity(0.3),
                    ),
                  ),
                  child: Center(
                    child: Text(
                      filter.toUpperCase(),
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: selected == filters.indexOf(filter)
                            ? AppColors.kPrimaryColor
                            : Colors.grey[700],
                      ),
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
