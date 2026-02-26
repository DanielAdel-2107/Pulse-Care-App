import 'package:flutter/material.dart';
import 'package:pulse_care/core/utilies/colors/app_colors.dart';
import 'package:pulse_care/features/user/profile/models/patient_profile.dart';
import 'package:pulse_care/features/user/settings/views/widgets/section_card.dart';

class ReadOnlySection extends StatelessWidget {
  final PatientProfile profile;

  const ReadOnlySection({required this.profile, super.key});

  @override
  Widget build(BuildContext context) {
    return SectionCard(
      title: 'Medical Information',
      icon: Icons.medical_services_outlined,
      iconColor: AppColors.kPrimaryColor,
      child: Column(
        children: [
          _profileItem('Age', '${profile.age} years', Icons.cake_outlined),
          _profileItem('Gender', profile.gender, Icons.male_outlined),
          _profileItem(
              'Hospital', profile.hospital, Icons.local_hospital_outlined),
          _profileItem(
              'Doctor', profile.doctor, Icons.medical_information_outlined),
        ],
      ),
    );
  }

  Widget _profileItem(String label, String value, IconData icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.grey.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: Colors.grey, size: 18),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppColors.kPrimaryColor,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
