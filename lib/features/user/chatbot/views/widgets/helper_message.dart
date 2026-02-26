import 'package:flutter/material.dart';
import 'package:pulse_care/core/utilies/colors/app_colors.dart';
import 'package:pulse_care/core/utilies/sizes/sized_config.dart';
import 'package:pulse_care/core/utilies/styles/app_text_styles.dart';

class HelperMessage extends StatelessWidget {
  const HelperMessage({
    super.key,
    required this.message,
    required this.onSend,
  });

  final String message;
  final VoidCallback? onSend;

  @override
  Widget build(BuildContext context) {
    return Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Expanded(
            child: Text(
              message,
              style: AppTextStyles.title14BlackBold,
            ),
          ),
          SizedBox(width: SizeConfig.width * 0.02),
          GestureDetector(
            onTap: onSend,
            child: Icon(
              Icons.send,
              color: AppColors.kPrimaryColor,
              size: SizeConfig.width * 0.045,
            ),
          ),
        ],
      );
  }
}
