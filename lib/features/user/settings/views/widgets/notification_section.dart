import 'package:flutter/material.dart';
import 'package:pulse_care/core/utilies/colors/app_colors.dart';
import 'package:pulse_care/features/user/settings/views/widgets/section_card.dart';

class NotificationSection extends StatelessWidget {
  final bool dailyNotification;
  final bool emergencyNotification;
  final ValueChanged<bool> onDailyChanged;
  final ValueChanged<bool> onEmergencyChanged;

  const NotificationSection({
    super.key,
    required this.dailyNotification,
    required this.emergencyNotification,
    required this.onDailyChanged,
    required this.onEmergencyChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SectionCard(
      title: 'Notifications',
      icon: Icons.notifications_outlined,
      iconColor: Colors.orange,
      child: Column(
        children: [
          SwitchListTile(
            title: const Text('Daily reminders'),
            subtitle: const Text(
                'Receive daily health tips and reminders at 10 AM.'),
            value: dailyNotification,
            activeColor: AppColors.kPrimaryColor,
            onChanged: onDailyChanged,
            contentPadding: const EdgeInsets.only(left: 16, right: 16),
          ),
          SwitchListTile(
            title: const Text('Emergency notifications'),
            subtitle: const Text(
                'Get notified immediately in case of high-risk alerts.'),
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