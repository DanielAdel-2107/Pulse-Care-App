import 'package:flutter/material.dart';
import 'package:pulse_care/features/user/dashboard/views/widgets/dashboard_screen_body.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: DashboardScreenBody(),
    );
  }
}

