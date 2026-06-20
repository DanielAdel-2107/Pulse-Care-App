import 'dart:developer';

import 'package:pulse_care/core/constants/app_constants.dart';

class EcgRecordModel {
  final List<double> values;
  final int samplingRate;
  final double? riskPercentage;
  final String? riskLevel;
  final DateTime createdAt;

  EcgRecordModel({
    required this.values,
    required this.samplingRate,
    this.riskPercentage,
    this.riskLevel,
    required this.createdAt,
  });

  Map<String, dynamic> toJson() {
    return {
      'ecg_values': values,
      'sampling_rate': samplingRate,
      'risk_percentage': riskPercentage,
      'risk_level': riskLevel,
      'created_at': createdAt.toIso8601String(),
    };
  }

  factory EcgRecordModel.fromJson(Map<String, dynamic> json) {
    return EcgRecordModel(
      values: (json['ecg_values'] as List)
          .map((e) => (e as num).toDouble())
          .toList(),
      samplingRate: json['sampling_rate'] as int,
      riskPercentage: json['risk_percentage'] != null
          ? (json['risk_percentage'] as num).toDouble()
          : null,
      riskLevel: json['risk_level'] as String?,
      createdAt: DateTime.parse(json['created_at']),
    );
  }
// مساعدات للعرض
  bool get isWarning =>
      (riskLevel?.toLowerCase().contains('warn') ?? false) ||
      (riskPercentage != null && riskPercentage! > 15.0);

  String get riskStatus {
    final risk = (riskPercentage ?? 0).clamp(0, 100);
    log('risk: $risk');
    if (risk <= 15) {
      return AppConstants.ecgFilters[1];
    } else if (risk <= 50) {
      return AppConstants.ecgFilters[2];
    } else {
      return AppConstants.ecgFilters[3];
    }
  }

  String get displayDuration =>
      '${(values.length / samplingRate / 60).toStringAsFixed(1)} min';
}
