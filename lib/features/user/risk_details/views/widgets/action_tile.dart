import 'package:flutter/material.dart';
import 'package:pulse_care/core/utilies/colors/app_colors.dart';

class ActionTile extends StatelessWidget {
  final String text;
  const ActionTile(this.text);

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
            color: AppColors.kPrimaryColor.withOpacity(0.1),
            shape: BoxShape.circle),
        child: Icon(Icons.check_circle, color: AppColors.kPrimaryColor, size: 20),
      ),
      title: Text(text,
          style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: Color(0xFF1B4332))),
      trailing:
          const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
      onTap: () {}, // Handle action tap
    );
  }
}
