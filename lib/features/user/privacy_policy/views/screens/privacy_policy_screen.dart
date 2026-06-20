import 'package:flutter/material.dart';
import 'package:pulse_care/core/utilies/colors/app_colors.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6FDF9),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: AppColors.kPrimaryColor),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Privacy Policy',
          style: TextStyle(
            color: AppColors.kPrimaryColor,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _section(
              title: 'Information We Collect',
              content:
                  'We collect information you provide directly, such as your name, email address, phone number, and health data including ECG readings, heart rate metrics, and lifestyle habits you enter into the app.',
            ),
            _section(
              title: 'How We Use Your Information',
              content:
                  'Your data is used to provide personalized health insights, generate ECG analysis and risk assessments, send reminders and notifications, and improve our services. We do not sell your personal data to third parties.',
            ),
            _section(
              title: 'Data Storage & Security',
              content:
                  'Your health data is stored securely using industry-standard encryption. We use Supabase for database hosting with proper access controls. You can delete your data at any time by contacting support.',
            ),
            _section(
              title: 'Data Sharing',
              content:
                  'With your explicit consent, selected health data may be shared with your designated healthcare provider. You can control data sharing preferences in the app settings at any time.',
            ),
            _section(
              title: 'Your Rights',
              content:
                  'You have the right to access, update, or delete your personal data at any time. You may also withdraw consent for data processing and request a copy of your data.',
            ),
            _section(
              title: 'Contact Us',
              content:
                  'If you have any questions about this Privacy Policy, please contact us at support@pulsecare.app.',
            ),
            const SizedBox(height: 20),
            Center(
              child: Text(
                'Last updated: June 2026',
                style: TextStyle(
                  color: Colors.grey[500],
                  fontSize: 12,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _section({required String title, required String content}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.kPrimaryColor,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            content,
            style: const TextStyle(
              fontSize: 14,
              color: Colors.black87,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }
}
