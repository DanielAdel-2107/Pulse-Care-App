import 'package:flutter/material.dart';
import 'package:pulse_care/core/constants/app_constants.dart';
import 'package:pulse_care/features/user/alarms/views/widgets/alert_card.dart';
import 'package:pulse_care/features/user/alarms/views/widgets/stat_card.dart';
import 'package:pulse_care/features/user/home/views/widgets/custom_header.dart';


const Color primaryGreen = Color(0xFF1B4332);

class AlertsScreenContent extends StatefulWidget {
  const AlertsScreenContent({super.key});

  @override
  State<AlertsScreenContent> createState() => _AlertsScreenContentState();
}

class _AlertsScreenContentState extends State<AlertsScreenContent>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;


  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _fadeAnimation,
      builder: (context, child) {
        return Opacity(
          opacity: _fadeAnimation.value,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const CustomHeader(
                  title: 'Alerts & Notifications',
                  subtitle: 'Stay informed about your health',
                  icon: Icons.notifications,
                ),
                const SizedBox(height: 16),
                _buildStatsRow(),
                const SizedBox(height: 24),
                // قائمة الـ alerts باستخدام widgets صغيرة
                ...AppConstants. alerts.map((alert) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: AlertCard(alert: alert),
                    )),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildStatsRow() {
    return Row(
      children: [
        Expanded(
          child: StatCard(
            icon: Icons.notifications_active,
            label: 'Active Alerts',
            value: '2',
            color: primaryGreen,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: StatCard(
            icon: Icons.info_outline,
            label: 'Info',
            value: '1',
            color: Colors.blue,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: StatCard(
            icon: Icons.warning,
            label: 'Urgent',
            value: '1',
            color: Colors.orange,
          ),
        ),
      ],
    );
  }
}

