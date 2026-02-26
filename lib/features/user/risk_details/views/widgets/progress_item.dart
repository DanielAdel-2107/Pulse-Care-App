import 'package:flutter/material.dart';
import 'package:pulse_care/core/utilies/colors/app_colors.dart';

class ProgressItem extends StatelessWidget {
  final String label;
  final String value;
  final bool improved;
  const ProgressItem(this.label, this.value, this.improved);

  @override
  Widget build(BuildContext context) {
    final color = improved ? AppColors.kPrimaryColor : Colors.red;
    final icon = improved ? Icons.trending_down : Icons.trending_up;
    return Column(
      children: [
        Text(label,
            style: const TextStyle(
                fontSize: 12, color: Colors.grey, fontWeight: FontWeight.w500)),
        const SizedBox(height: 8),
        Text(value,
            style: TextStyle(
                fontSize: 24, fontWeight: FontWeight.bold, color: color)),
        Icon(icon, color: color, size: 20),
      ],
    );
  }
}
