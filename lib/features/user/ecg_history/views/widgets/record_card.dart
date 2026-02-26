import 'package:flutter/material.dart';
import 'package:pulse_care/core/app_route/route_names.dart';
import 'package:pulse_care/core/utilies/colors/app_colors.dart';
import 'package:pulse_care/core/utilies/extensions/app_extensions.dart';
import 'package:pulse_care/core/utilies/sizes/sized_config.dart';
import 'package:pulse_care/features/user/dashboard/models/ecg_sample_model.dart';
import 'package:pulse_care/features/user/ecg_history/views/widgets/details_row.dart';
import 'package:pulse_care/features/user/ecg_history/views/widgets/mini_ecg_painter.dart';

class RecordCard extends StatelessWidget {
  const RecordCard({
    super.key,
    required this.record,
    required this.number,
  });
  final EcgRecordModel record;
  final int number;
  @override
  Widget build(BuildContext context) {
    final isWarn = record.isWarning;
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
              color: Colors.black12, blurRadius: 16, offset: Offset(0, 8)),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: () {
            context.pushScreen(RouteNames.ecgDetailsScreen,
                arguments: record.toJson());
          },
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: SizeConfig.width * 0.04,
              vertical: SizeConfig.height * 0.02,
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: SizeConfig.width * 0.12,
                  height: SizeConfig.width * 0.12,
                  decoration: BoxDecoration(
                    color: isWarn
                        ? Colors.red.withOpacity(0.12)
                        : AppColors.kPrimaryColor.withOpacity(0.12),
                    shape: BoxShape.circle,
                    border: Border.all(
                        color: isWarn ? Colors.red : AppColors.kPrimaryColor,
                        width: 2),
                  ),
                  child: Icon(
                    isWarn ? Icons.warning_amber_rounded : Icons.favorite,
                    color: isWarn ? Colors.red[800] : AppColors.kPrimaryColor,
                    size: SizeConfig.width * 0.06,
                  ),
                ),
                SizedBox(width: SizeConfig.width * 0.04),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      DetailRow(
                          icon: Icons.calendar_today,
                          text: record.createdAt.toString().substring(0, 10)),
                      DetailRow(
                        icon: Icons.access_time,
                        text:
                            '${record.createdAt.hour.toString().padLeft(2, '0')}:${record.createdAt.minute.toString().padLeft(2, '0')}',
                      ),
                      DetailRow(
                          icon: Icons.timer, text: record.displayDuration),
                      SizedBox(height: SizeConfig.height * 0.01),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Container(
                          height: SizeConfig.height * 0.12,
                          color: Colors.grey.withOpacity(0.05),
                          child: CustomPaint(
                            painter: MiniEcgPainter(
                              ecgValues: record.values,
                              isWarning: record.isWarning,
                            ),
                            size: Size.infinite,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
