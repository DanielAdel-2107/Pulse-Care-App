import 'package:flutter/material.dart';
import 'package:pulse_care/core/utilies/colors/app_colors.dart';
import 'package:pulse_care/features/user/trends_history/models/risk_movement.dart';

class RiskMovementsCard extends StatelessWidget {
  final List<RiskMovement> movements;

  const RiskMovementsCard({super.key, required this.movements});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.07), blurRadius: 14, offset: const Offset(0, 6)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.trending_up_rounded, color: AppColors.kPrimaryColor),
              const SizedBox(width: 10),
              const Text('Risk Changes',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Color(0xFF1B4332))),
            ],
          ),
          const SizedBox(height: 16),
          if (movements.isEmpty)
            const Text('No significant changes in the selected period', style: TextStyle(color: Colors.grey))
          else
            ...movements.map(
              (m) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Row(
                  children: [
                    Icon(
                      m.isImprovement ? Icons.arrow_downward_rounded : Icons.arrow_upward_rounded,
                      color: m.isImprovement ? Colors.green : Colors.red,
                      size: 20,
                    ),
                    const SizedBox(width: 12),
                    Expanded(child: Text(m.description, style: const TextStyle(fontSize: 14))),
                    Text(
                      '${m.change >= 0 ? '+' : ''}${m.change.toStringAsFixed(1)}%',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: m.isImprovement ? Colors.green : Colors.red,
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
