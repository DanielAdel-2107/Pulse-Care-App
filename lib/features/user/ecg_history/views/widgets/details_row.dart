import 'package:flutter/material.dart';
import 'package:pulse_care/core/utilies/sizes/sized_config.dart';
import 'package:pulse_care/core/utilies/styles/app_text_styles.dart';

class DetailRow extends StatelessWidget {
  const DetailRow({
    super.key,
    required this.icon,
    required this.text,
  });
  final IconData icon;
  final String text;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: SizeConfig.height * 0.005),
      child: Row(
        children: [
          Icon(icon, size: SizeConfig.width * 0.04, color: Colors.grey[600]),
          SizedBox(width: SizeConfig.width * 0.02),
          Text(text, style: AppTextStyles.title14Grey700),
        ],
      ),
    );
  }
}
