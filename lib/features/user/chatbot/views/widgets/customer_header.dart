import 'package:flutter/material.dart';
import 'package:pulse_care/core/utilies/colors/app_colors.dart';
import 'package:pulse_care/core/utilies/sizes/sized_config.dart';
import 'package:pulse_care/core/utilies/styles/app_text_styles.dart';

class CustomHeader extends StatelessWidget {
  const CustomHeader({super.key, this.icon, this.title, this.child});
  final String? title;
  final IconData? icon;
  final Widget? child;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        vertical: SizeConfig.height * 0.03,
        horizontal: SizeConfig.width * 0.04,
      ),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.kPrimaryColor,
            AppColors.kPrimaryColor.withOpacity(0.5)
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(32),
          bottomRight: Radius.circular(32),
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.kPrimaryColor.withOpacity(0.3),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: SafeArea(
        child: child ??
            Row(
              children: [
                Text(
                  title ?? "",
                  style: AppTextStyles.title24WhiteW500,
                ),
                Spacer(),
                Icon(
                  icon,
                  color: Colors.white,
                  size: SizeConfig.height * 0.04,
                ),
              ],
            ),
      ),
    );
  }
}
