import 'package:flutter/material.dart';
import 'package:pulse_care/core/utilies/colors/app_colors.dart';
import 'package:pulse_care/core/utilies/sizes/sized_config.dart';
import 'package:pulse_care/core/utilies/styles/app_text_styles.dart';

class ECGStatusCard extends StatelessWidget {
  const ECGStatusCard({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: SizeConfig.width * 0.04,
        vertical: SizeConfig.height * 0.02,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.kPrimaryColor.withOpacity(0.15),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        children: [
          Icon(Icons.favorite,
              color: AppColors.kPrimaryColor, size: SizeConfig.width * 0.1),
          SizedBox(width: SizeConfig.width * 0.03),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Device Connected',
                style: AppTextStyles.title16BlackBold,
              ),
              SizedBox(height: SizeConfig.height * 0.003),
              Text(
                'Last Reading: 3 mins ago',
                style: AppTextStyles.title12BlackColor54,
              ),
            ],
          ),
          const Spacer(),
          Container(
            width: SizeConfig.width * 0.15,
            height: SizeConfig.width * 0.075,
            decoration: BoxDecoration(
              color: AppColors.kPrimaryColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Center(
              child: Text('ECG', style: AppTextStyles.title16PrimaryColorBold),
            ),
          ),
        ],
      ),
    );
  }
}
