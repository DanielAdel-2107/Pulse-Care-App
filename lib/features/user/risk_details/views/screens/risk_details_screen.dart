import 'package:flutter/material.dart';
import 'package:pulse_care/features/user/home/views/widgets/custom_header.dart';
import 'package:pulse_care/features/user/risk_details/views/widgets/action_section.dart';
import 'package:pulse_care/features/user/risk_details/views/widgets/hero_risk_card.dart';
import 'package:pulse_care/features/user/risk_details/views/widgets/progress_section.dart';
import 'package:pulse_care/features/user/risk_details/views/widgets/status_explanation.dart';
import 'package:pulse_care/features/user/risk_details/views/widgets/why_section.dart';

class RiskDetailsScreen extends StatelessWidget {
  const RiskDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6FDF9),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: const [
              CustomHeader(
                title: 'Heart Risk',
                subtitle: 'Monitor your heart health progress',
                icon: Icons.monitor_heart,
              ),
              SizedBox(height: 16),
              HeroRiskCard(),
              SizedBox(height: 24),
              StatusExplanation(),
              SizedBox(height: 24),
              WhySection(),
              SizedBox(height: 24),
              ProgressSection(),
              SizedBox(height: 24),
              ActionSection(),
              SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}


