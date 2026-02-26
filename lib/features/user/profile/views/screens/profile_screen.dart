import 'package:flutter/material.dart';
import 'package:pulse_care/core/cache/cache_helper.dart';
import 'package:pulse_care/core/di/dependancy_injection.dart';
import 'package:pulse_care/features/user/profile/models/patient_profile.dart';
import 'package:pulse_care/features/user/profile/views/widgets/editable_section.dart';
import 'package:pulse_care/features/user/profile/views/widgets/profile_header.dart';
import 'package:pulse_care/features/user/profile/views/widgets/read_only_section.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String _activityLevel = 'Moderate';
  String _stressLevel = 'Low';
  final _weightController = TextEditingController(text: '75.0');

  final PatientProfile _profile = PatientProfile(
    name: getIt<CacheHelper>().getUserModel()?.fullName ?? 'John Doe',
    age: 32,
    gender: 'Male',
    hospital: 'Sohag General Hospital',
    doctor: 'Dr. Ahmed Smith',
    weight: 75.0,
    activityLevel: 'Moderate',
    smoking: false,
    stressLevel: 'Low',
  );

  @override
  void dispose() {
    _weightController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6FDF9),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
        title: const Text(
          'Profile',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            ProfileHeader(profile: _profile),
            const SizedBox(height: 24),
            ReadOnlySection(profile: _profile),
            const SizedBox(height: 24),
            EditableSection(
              activityLevel: _activityLevel,
              stressLevel: _stressLevel,
              weightController: _weightController,
              onActivityChanged: (v) => setState(() => _activityLevel = v),
              onStressChanged: (v) => setState(() => _stressLevel = v),
            ),
          ],
        ),
      ),
    );
  }
}

