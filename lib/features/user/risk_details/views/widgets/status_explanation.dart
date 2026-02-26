import 'package:flutter/material.dart';
import 'package:pulse_care/core/utilies/colors/app_colors.dart';

class StatusExplanation extends StatelessWidget {
  const StatusExplanation();

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 16,
        ),
        child: Row(
          children: [
            Icon(Icons.info_outline, color: AppColors.kPrimaryColor, size: 28),
            const SizedBox(width: 12),
            const Expanded(
              child: Text(
                'Low risk means your recent ECG and lifestyle patterns are supporting your heart health. Continue monitoring for sustained benefits.',
                style: TextStyle(
                    fontSize: 14, color: Color(0xFF1B4332), height: 1.5),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
