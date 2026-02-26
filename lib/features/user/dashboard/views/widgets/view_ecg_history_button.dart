import 'package:flutter/material.dart';
import 'package:pulse_care/core/app_route/route_names.dart';
import 'package:pulse_care/core/components/custom_elevavted_button_with_title.dart';
import 'package:pulse_care/core/utilies/extensions/app_extensions.dart';
import 'package:pulse_care/core/utilies/sizes/sized_config.dart';
import 'package:pulse_care/features/user/dashboard/models/ecg_sample_model.dart';

class ViewECGHistoryButton extends StatelessWidget {
  const ViewECGHistoryButton({
    super.key,
    required this.records,
  });
  final List<EcgRecordModel> records;
  @override
  Widget build(BuildContext context) {
    return CustomElevatedButtonWithIcon(
      title: 'View ECG History',
      icon: Icons.history,
      height: SizeConfig.height * 0.07,
      onPressed: () {
        context.pushScreen(RouteNames.ecgHistoryScreen,
            arguments: records.map((e) => e.toJson()).toList());
      },
      iconAlignment: IconAlignment.start,
    );
  }
}
