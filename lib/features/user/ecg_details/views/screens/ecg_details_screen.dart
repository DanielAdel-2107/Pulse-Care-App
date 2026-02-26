import 'package:flutter/material.dart';
import 'package:pulse_care/features/user/ecg_details/views/widgets/doctor_insight_card.dart';
import 'package:pulse_care/features/user/ecg_details/views/widgets/ecg_wave_card.dart';
import 'package:pulse_care/features/user/ecg_details/views/widgets/history_button.dart';
import 'package:pulse_care/features/user/ecg_details/views/widgets/metrics_row.dart';
import 'package:pulse_care/features/user/ecg_details/views/widgets/status_card.dart';
import 'package:pulse_care/features/user/home/views/widgets/custom_header.dart';


class EcgDetailsScreen extends StatelessWidget {
  final String? sessionId;

  const EcgDetailsScreen({super.key, this.sessionId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6FDF9),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              CustomHeader(
                title: 'ECG Session',
                subtitle: sessionId != null
                    ? 'Session ID: $sessionId'
                    : 'Detailed analysis of your reading',
                icon: Icons.monitor_heart_rounded,
                trailing: const Icon(Icons.share, color: Colors.black54),
                onTrailingTap: () {
                  // TODO: Handle share ECG
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('ECG shared successfully!')),
                  );
                },
              ),
              const SizedBox(height: 16),
              const EcgWaveCard(),
              const SizedBox(height: 24),
              const StatusCard(),
              const SizedBox(height: 20),
              const MetricsRow(),
              const SizedBox(height: 24),
              const DoctorInsightCard(),
              const SizedBox(height: 32),
              const HistoryButton(),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}
