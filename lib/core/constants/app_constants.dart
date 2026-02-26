import 'package:flutter/material.dart';
import 'package:pulse_care/features/user/alarms/models/alert_model.dart';

class AppConstants {
  // --> Chatbot helper messages
  static const List<String> chatbotHelperMessage = [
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

  static final List<String> ecgFilters = [
    'All',
    'Low Risk',
    'Medium Risk',
    'High Risk'
  ];
  static final List<AlertItem> alerts = [
    AlertItem(
      id: '1',
      title: 'High Risk Detected',
      message:
          'Your latest ECG shows elevated risk. Please schedule a check-up.',
      type: AlertType.urgent,
      timestamp: DateTime.now().subtract(const Duration(hours: 2)),
      icon: Icons.warning_amber_rounded,
    ),
    AlertItem(
      id: '2',
      title: 'Missing ECG Reading',
      message: 'No reading in 24 hours. Take a quick ECG now to stay on track.',
      type: AlertType.reminder,
      timestamp: DateTime.now().subtract(const Duration(hours: 5)),
      icon: Icons.schedule,
    ),
    AlertItem(
      id: '3',
      title: 'Doctor Note Received',
      message: 'Dr. Smith has reviewed your data and added a note.',
      type: AlertType.info,
      timestamp: DateTime.now().subtract(const Duration(days: 1)),
      icon: Icons.medical_information,
    ),
    AlertItem(
      id: '4',
      title: 'Activity Low',
      message: 'Your daily steps are below target. Aim for 10,000 steps today.',
      type: AlertType.reminder,
      timestamp: DateTime.now().subtract(const Duration(days: 2)),
      icon: Icons.directions_walk,
    ),
  ];
}
