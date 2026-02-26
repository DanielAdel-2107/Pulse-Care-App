import 'package:flutter/material.dart';

enum AlertType { urgent, reminder, info }

class AlertItem {
  final String id;
  final String title;
  final String message;
  final AlertType type;
  final DateTime timestamp;
  final IconData icon;

  const AlertItem({
    required this.id,
    required this.title,
    required this.message,
    required this.type,
    required this.timestamp,
    required this.icon,
  });
}

extension DateTimeExtension on DateTime {
  bool get isToday {
    final now = DateTime.now();
    return year == now.year && month == now.month && day == now.day;
  }
}