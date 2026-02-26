import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pulse_care/features/user/dashboard/models/ecg_sample_model.dart';
import 'package:pulse_care/features/user/ecg_history/view_models/cubit/filter_ecg_records_cubit.dart';
import 'package:pulse_care/features/user/ecg_history/views/widgets/ecg_history_screen_body.dart';

class EcgHistoryScreen extends StatelessWidget {
  const EcgHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments
        as List<Map<String, dynamic>>?;
    final ecgRecords = args!
        .map((recordJson) => EcgRecordModel.fromJson(recordJson))
        .toList();
    return Scaffold(
      backgroundColor: const Color(0xFFF6FDF9),
      body: BlocProvider(
        create: (context) => FilterEcgRecordsCubit(records: ecgRecords),
        child: const EcgHistoryScreenBody(),
      ),
    );
  }
}
