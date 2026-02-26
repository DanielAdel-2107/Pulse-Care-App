import 'package:flutter/material.dart';
import 'package:pulse_care/core/utilies/colors/app_colors.dart';

class WhyTile extends StatelessWidget {
  final IconData icon;
  final String text;
  const WhyTile(this.icon, this.text);

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: CircleAvatar(
        radius: 20,
        backgroundColor: AppColors.kPrimaryColor.withOpacity(0.1),
        child: Icon(icon, color: AppColors.kPrimaryColor  , size: 20),
      ),
      title: Text(text,
          style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: Color(0xFF1B4332))),
    );
  }
}

