import 'dart:math';

import 'package:pulse_care/core/di/dependancy_injection.dart';
import 'package:pulse_care/core/network/supabase/database/add_data.dart';
import 'package:pulse_care/core/network/supabase/database/get_data_with_spacific_id.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class NotificationService {
  final supabase = getIt<SupabaseClient>();

  static const List<String> _dailyTips = [
    "Understand your ECG in a simple and clear way.",
    "Get easy tips to improve your heart health.",
    "Learn how stress, rest, and activity affect your heart rate.",
    "Discover small daily habits that help you feel better.",
    "Stay hydrated — drink 8 glasses of water daily for steady heart rhythms.",
    "Walk 30 minutes every day to strengthen your heart and improve ECG readings.",
    "Eat more heart-friendly foods: leafy greens, nuts, berries & fatty fish.",
    "Practice 5-minute deep breathing to lower stress and calm your heart rate.",
    "Sleep 7–9 hours every night — good rest gives you a cleaner ECG.",
    "Cut down on salt and processed foods to keep your blood pressure healthy.",
    "Track your ECG regularly so you can see your progress over time.",
    "Maintain a healthy weight — even losing 5 kg makes a big difference to your heart.",
  ];

  static String _getRandomTip() =>
      _dailyTips[Random().nextInt(_dailyTips.length)];

  Future<void> createDailyHeartTip() async {
    final exists = await hasNotificationToday('Heart Care Reminder');
    if (!exists) {
      await createNotification(
        title: 'Heart Care Reminder',
        message: _getRandomTip(),
        type: 'info',
      );
    }
  }

  Future<void> createNotification({
    required String title,
    required String message,
    required String type,
  }) async {
    try {
      await addData(
        tableName: "notifications",
        data: {
          'user_id': supabase.auth.currentUser!.id,
          'title': title,
          'message': message,
          'type': type,
        },
      );
    } catch (_) {}
  }

  Future<bool> hasNotificationToday(String title) async {
    try {
      final now = DateTime.now();
      final startOfDay = DateTime(now.year, now.month, now.day);
      final existing = await supabase
          .from('notifications')
          .select()
          .eq('user_id', supabase.auth.currentUser!.id)
          .eq('title', title)
          .gte('created_at', startOfDay.toIso8601String());
      return existing.isNotEmpty;
    } catch (_) {
      return true;
    }
  }

  Future<void> checkAndCreateEcgNotifications(
      List<Map<String, dynamic>> records) async {
    if (records.isEmpty) {
      final exists =
          await hasNotificationToday('Welcome to Pulse Care');
      if (!exists) {
        await createNotification(
          title: 'Welcome to Pulse Care',
          message:
              'Start your first ECG reading to get heart health insights.',
          type: 'info',
        );
      }
      return;
    }

    final latest = records.last;
    final riskLevel = latest['risk_level'] as String?;
    final riskPercentage = latest['risk_percentage'] as num?;

    if (riskLevel != null &&
        riskLevel.toLowerCase().contains('high') &&
        (riskPercentage == null || riskPercentage > 50)) {
      final exists = await hasNotificationToday('High Risk Detected');
      if (!exists) {
        await createNotification(
          title: 'High Risk Detected',
          message:
              'Your latest ECG shows elevated risk (${riskPercentage?.toStringAsFixed(0) ?? "N/A"}%). Please schedule a check-up.',
          type: 'urgent',
        );
      }
    }

    if (riskLevel != null &&
        riskLevel.toLowerCase().contains('medium') &&
        (riskPercentage != null && riskPercentage > 15 && riskPercentage <= 50)) {
      final exists = await hasNotificationToday('Moderate Risk Notice');
      if (!exists) {
        await createNotification(
          title: 'Moderate Risk Notice',
          message:
              'Your ECG indicates moderate risk (${riskPercentage.toStringAsFixed(0)}%). Monitor your health closely.',
          type: 'reminder',
        );
      }
    }
  }

  Future<void> checkAndCreateMissedReadingNotification(
      List<Map<String, dynamic>> records) async {
    if (records.isEmpty) return;

    final latestCreatedAt = DateTime.parse(records.last['created_at']);
    final hoursSinceLastReading =
        DateTime.now().difference(latestCreatedAt).inHours;

    if (hoursSinceLastReading >= 24) {
      final exists = await hasNotificationToday('Missing ECG Reading');
      if (!exists) {
        await createNotification(
          title: 'Missing ECG Reading',
          message:
              'No reading in ${hoursSinceLastReading ~/ 24} day(s). Take a quick ECG now to stay on track.',
          type: 'reminder',
        );
      }
    }
  }
}
