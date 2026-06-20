import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pulse_care/core/di/dependancy_injection.dart';
import 'package:pulse_care/core/network/supabase/database/get_data_with_spacific_id.dart';
import 'package:pulse_care/core/services/notification_service.dart';
import 'package:pulse_care/features/user/alarms/models/alert_model.dart';
import 'package:pulse_care/features/user/alarms/view_models/cubit/notifications_cubit.dart';
import 'package:pulse_care/features/user/alarms/views/widgets/alert_card.dart';
import 'package:pulse_care/features/user/alarms/views/widgets/stat_card.dart';
import 'package:pulse_care/features/user/home/views/widgets/custom_header.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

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
    context.read<NotificationsCubit>().getNotifications();
    _checkMissedReading();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
    _animationController.forward();
  }

  Future<void> _checkMissedReading() async {
    try {
      final supabase = getIt<SupabaseClient>();
      final response = await getDataWithSpacificId(
        tableName: "ecg_records",
        primaryKey: "user_id",
        id: supabase.auth.currentUser!.id,
        orderBy: "created_at",
      );
      final service = NotificationService();
      await service.checkAndCreateMissedReadingNotification(response);
      if (context.mounted) {
        context.read<NotificationsCubit>().getNotifications();
      }
    } catch (_) {}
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
                BlocBuilder<NotificationsCubit, NotificationsState>(
                  builder: (context, state) {
                    final cubit = context.read<NotificationsCubit>();
                    return _buildStatsRow(cubit);
                  },
                ),
                const SizedBox(height: 24),
                BlocBuilder<NotificationsCubit, NotificationsState>(
                  builder: (context, state) {
                    if (state is NotificationsLoading) {
                      return const Center(
                        child: Padding(
                          padding: EdgeInsets.all(32),
                          child: CircularProgressIndicator(),
                        ),
                      );
                    }
                    final cubit = context.read<NotificationsCubit>();
                    final notifications = cubit.notifications;
                    if (notifications.isEmpty) {
                      return Center(
                        child: Padding(
                          padding: const EdgeInsets.all(32),
                          child: Column(
                            children: [
                              Icon(Icons.notifications_off,
                                  size: 64, color: Colors.grey[300]),
                              const SizedBox(height: 16),
                              Text(
                                'No notifications yet',
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Colors.grey[500],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }
                    return Column(
                      children: notifications
                          .map((n) => Padding(
                                padding: const EdgeInsets.only(bottom: 12),
                                child: AlertCard(
                                  alert: AlertItem(
                                    id: n.id ?? '',
                                    title: n.title,
                                    message: n.message,
                                    type: _alertTypeFromString(n.type),
                                    timestamp: n.createdAt,
                                    icon: _iconFromType(n.type),
                                  ),
                                ),
                              ))
                          .toList(),
                    );
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildStatsRow(NotificationsCubit cubit) {
    final total = cubit.notifications.length;
    final urgent = cubit.urgentCount;
    final info = total - urgent -
        cubit.notifications.where((n) => n.type == 'reminder').length;
    return Row(
      children: [
        Expanded(
          child: StatCard(
            icon: Icons.notifications_active,
            label: 'Notifications',
            value: '$total',
            color: const Color(0xFF1B4332),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: StatCard(
            icon: Icons.info_outline,
            label: 'Info',
            value: '$info',
            color: Colors.blue,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: StatCard(
            icon: Icons.warning,
            label: 'Urgent',
            value: '$urgent',
            color: Colors.orange,
          ),
        ),
      ],
    );
  }

  AlertType _alertTypeFromString(String type) {
    switch (type) {
      case 'urgent':
        return AlertType.urgent;
      case 'reminder':
        return AlertType.reminder;
      default:
        return AlertType.info;
    }
  }

  IconData _iconFromType(String type) {
    switch (type) {
      case 'urgent':
        return Icons.warning_amber_rounded;
      case 'reminder':
        return Icons.schedule;
      default:
        return Icons.info_outline;
    }
  }
}
