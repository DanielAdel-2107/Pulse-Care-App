import 'package:flutter/material.dart';
import 'package:pulse_care/core/utilies/colors/app_colors.dart';

class DoctorInsightCard extends StatelessWidget {
  const DoctorInsightCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.kPrimaryColor.withOpacity(0.1),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.medical_information, color: AppColors.kPrimaryColor, size: 22),
              SizedBox(width: 8),
              Text(
                'Medical Insight',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                  color: AppColors.kPrimaryColor, // primaryGreen,
                ),
              ),
            ],
          ),
          SizedBox(height: 14),
          Text(
            'Your ECG reading shows a stable heart rhythm. Maintaining daily physical activity can help keep your heart health balanced. No immediate concerns, but regular check-ups are recommended.',
            style: TextStyle(color: Colors.black87, height: 1.5),
          ),
        ],
      ),
    );
  }
}
