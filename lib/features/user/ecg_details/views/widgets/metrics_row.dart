import 'package:flutter/material.dart';
import 'package:pulse_care/features/user/ecg_details/views/widgets/metric_card.dart';

class MetricsRow extends StatelessWidget {
  const MetricsRow({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        Expanded(child: MetricCard(title: 'Heart Rate', value: '72 BPM', icon: Icons.monitor_heart)),
        SizedBox(width: 12),
        Expanded(child: MetricCard(title: 'Duration', value: '2 min', icon: Icons.timer)),
        SizedBox(width: 12),
        Expanded(child: MetricCard(title: 'Quality', value: 'Good', icon: Icons.check_circle)),
      ],
    );
  }
}

