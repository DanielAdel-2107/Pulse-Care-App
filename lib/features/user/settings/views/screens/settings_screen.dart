import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pulse_care/core/app_route/route_names.dart';
import 'package:pulse_care/core/cache/cache_helper.dart';
import 'package:pulse_care/core/di/dependancy_injection.dart';
import 'package:pulse_care/core/local_notifications/local_notifications_services.dart';
import 'package:pulse_care/core/services/notification_service.dart';
import 'package:pulse_care/core/utilies/colors/app_colors.dart';
import 'package:pulse_care/core/utilies/extensions/app_extensions.dart';
import 'package:pulse_care/features/user/privacy_policy/views/screens/privacy_policy_screen.dart';
import 'package:pulse_care/features/user/profile/views/screens/profile_screen.dart';
import 'package:pulse_care/features/user/settings/view_models/cubit/emergency_contacts_cubit.dart';
import 'package:pulse_care/features/user/settings/views/widgets/consent_section.dart';
import 'package:pulse_care/features/user/settings/views/widgets/emergency_contacts_section.dart';
import 'package:pulse_care/features/user/settings/views/widgets/notification_section.dart';
import 'package:pulse_care/features/user/settings/views/widgets/settings_nav_item.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _dataSharingConsent = true;
  bool _emergencyNotification = true;

  @override
  void initState() {
    super.initState();
    context.read<EmergencyContactsCubit>().getContacts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6FDF9),
      body: Column(
        children: [
          _buildHeader(),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SettingsNavItem(
                    icon: Icons.person_outline,
                    title: 'Profile',
                    subtitle: 'View and edit your personal info',
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const ProfileScreen()),
                    ),
                  ),
                  const SizedBox(height: 12),
                  SettingsNavItem(
                    icon: Icons.privacy_tip_outlined,
                    title: 'Privacy Policy',
                    subtitle: 'Learn how we protect your data',
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const PrivacyPolicyScreen()),
                    ),
                  ),
                  const SizedBox(height: 24),
                  ConsentSection(
                    dataSharingConsent: _dataSharingConsent,
                    emergencyNotification: _emergencyNotification,
                    onDataSharingChanged: (v) =>
                        setState(() => _dataSharingConsent = v),
                    onEmergencyChanged: (v) =>
                        setState(() => _emergencyNotification = v),
                  ),
                  const SizedBox(height: 24),
                  NotificationSection(
                    dailyNotification: getIt<CacheHelper>()
                            .getData(key: "dailyNotification") ??
                        false,
                    emergencyNotification: getIt<CacheHelper>()
                            .getData(key: "emergencyNotification") ??
                        false,
                    onDailyChanged: (value) async {
                      setState(() {
                        getIt<CacheHelper>()
                            .saveData(key: "dailyNotification", value: value);
                      });

                      if (value) {
                        await LocalNotificationsServices
                            .showNotificationFirstThenDaily10AM();
                        await NotificationService().createDailyHeartTip();
                      } else {
                        await LocalNotificationsServices.cancelNotifications();
                      }
                    },
                    onEmergencyChanged: (value) {
                      setState(() {
                        getIt<CacheHelper>().saveData(
                            key: "emergencyNotification", value: value);
                      });
                    },
                  ),
                  const SizedBox(height: 24),
                  const EmergencyContactsSection(),
                  const SizedBox(height: 32),
                  _buildLogoutButton(context),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 40, 16, 20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.kPrimaryColor.withOpacity(0.1),
            Colors.transparent
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: SafeArea(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Settings',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: AppColors.kPrimaryColor,
                  ),
                ),
                const Text(
                  'Manage your account and privacy',
                  style: TextStyle(fontSize: 14, color: Colors.grey),
                ),
              ],
            ),
            CircleAvatar(
              radius: 20,
              backgroundColor: AppColors.kPrimaryColor.withOpacity(0.2),
              child: Icon(Icons.settings, color: AppColors.kPrimaryColor),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLogoutButton(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 52,
      decoration: BoxDecoration(
        color: Colors.red.withOpacity(0.1),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.red.withOpacity(0.3)),
      ),
      child: TextButton.icon(
        style: TextButton.styleFrom(foregroundColor: Colors.red),
        onPressed: () => _showLogoutDialog(context),
        icon: const Icon(Icons.logout),
        label: const Text('Logout',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Row(
          children: [
            Icon(Icons.logout, color: Colors.red),
            SizedBox(width: 8),
            Text('Logout'),
          ],
        ),
        content: const Text(
            'Are you sure you want to logout? Your session will end.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              context.pushAndRemoveUntilScreen(RouteNames.signInScreen);
            },
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Logout'),
          ),
        ],
      ),
    );
  }
}
