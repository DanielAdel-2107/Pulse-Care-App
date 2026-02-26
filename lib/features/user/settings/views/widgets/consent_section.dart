import 'package:flutter/material.dart';
import 'package:pulse_care/core/utilies/colors/app_colors.dart';
import 'package:pulse_care/features/user/settings/views/widgets/section_card.dart';

class ConsentSection extends StatelessWidget {
  final bool dataSharingConsent;
  final bool emergencyNotification;
  final ValueChanged<bool> onDataSharingChanged;
  final ValueChanged<bool> onEmergencyChanged;

  const ConsentSection({
    super.key,
    required this.dataSharingConsent,
    required this.emergencyNotification,
    required this.onDataSharingChanged,
    required this.onEmergencyChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SectionCard(
      title: 'Privacy & Consent',
      icon: Icons.privacy_tip_outlined,
      iconColor: Colors.purple,
      child: Column(
        children: [
          SwitchListTile(
            title: const Text('Share data with doctor'),
            subtitle: const Text(
                'Allow your doctor to access your health data for better care.'),
            value: dataSharingConsent,
            activeColor: AppColors.kPrimaryColor,
            onChanged: onDataSharingChanged,
            contentPadding: const EdgeInsets.only(left: 16, right: 16),
          ),
          SwitchListTile(
            title: const Text('Emergency notifications'),
            subtitle: const Text(
                'Notify emergency contacts in case of high risk alerts.'),
            value: emergencyNotification,
            activeColor: AppColors.kPrimaryColor,
            onChanged: onEmergencyChanged,
            contentPadding: const EdgeInsets.only(left: 16, right: 16),
          ),
        ],
      ),
    );
  }
}
