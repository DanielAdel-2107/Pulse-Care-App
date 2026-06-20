import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pulse_care/core/utilies/colors/app_colors.dart';
import 'package:pulse_care/features/user/dashboard/models/ecg_sample_model.dart';
import 'package:pulse_care/features/user/dashboard/view_models/cubit/ecg_history_cubit.dart';
import 'package:pulse_care/features/user/ecg_history/views/screens/ecg_history_screen.dart';
import 'package:pulse_care/features/user/trends_history/models/risk_movement.dart';
import 'package:pulse_care/features/user/trends_history/views/widgets/latest_ecg_waveform.dart';
import 'package:pulse_care/features/user/trends_history/views/widgets/risk_movements_card.dart';
import 'package:pulse_care/features/user/trends_history/views/widgets/time_filter_selector.dart';
import 'package:pulse_care/features/user/trends_history/views/widgets/trend_chart_card.dart';

class TrendsHistoryScreen extends StatefulWidget {
  const TrendsHistoryScreen({super.key});

  @override
  State<TrendsHistoryScreen> createState() => _TrendsHistoryScreenState();
}

class _TrendsHistoryScreenState extends State<TrendsHistoryScreen> {
  TimeFilter _selectedFilter = TimeFilter.weekly;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<EcgHistoryCubit, EcgHistoryState>(
      builder: (context, state) {
        final records = context.read<EcgHistoryCubit>().ecgRecords;

        final filteredRecords = _getFiltered(_selectedFilter, records);
        final heartRateSpots = _getHeartRateSpots(filteredRecords);
        final riskScoreSpots = _getRiskScoreSpots(filteredRecords);
        final movements = _calculateMovements(filteredRecords);

        return SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TimeFilterSelector(
                selectedFilter: _selectedFilter,
                onFilterChanged: (filter) => setState(() => _selectedFilter = filter),
              ),
              const SizedBox(height: 24),
              TrendChartCard(
                title: 'Heart Rate Trend',
                color: AppColors.kPrimaryColor,
                spots: heartRateSpots,
                minY: 45,
                maxY: 165,
                unit: 'bpm',
                noDataText: 'No sufficient data yet',
              ),
              const SizedBox(height: 24),
              TrendChartCard(
                title: 'Risk Score Trend',
                color: Colors.orange,
                spots: riskScoreSpots,
                minY: 0,
                maxY: 100,
                unit: '%',
                noDataText: 'No risk data available yet',
              ),
              const SizedBox(height: 24),
              LatestEcgWaveform(records: records),
              const SizedBox(height: 24),
              RiskMovementsCard(movements: movements),
              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                height: 54,
                child: ElevatedButton.icon(
                  icon: const Icon(Icons.history),
                  label: const Text('View ECG History', style: TextStyle(fontSize: 16)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.kPrimaryColor,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  ),
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const EcgHistoryScreen()),
                  ),
                ),
              ),
              const SizedBox(height: 40),
            ],
          ),
        );
      },
    );
  }

  List<EcgRecordModel> _getFiltered(TimeFilter filter, List<EcgRecordModel> records) {
    final now = DateTime.now();
    final subtract = switch (filter) {
      TimeFilter.daily => const Duration(days: 1),
      TimeFilter.weekly => const Duration(days: 7),
      TimeFilter.monthly => const Duration(days: 30),
    };

    final list = records.where((r) => r.createdAt.isAfter(now.subtract(subtract))).toList();
    list.sort((a, b) => a.createdAt.compareTo(b.createdAt));
    return list;
  }

  List<FlSpot> _getHeartRateSpots(List<EcgRecordModel> filtered) {
    if (filtered.isEmpty) return [];
    return filtered.asMap().entries.map((e) {
      final r = e.value;
      double bpm = 68 + ((r.riskPercentage ?? 0) * 0.75);
      return FlSpot(e.key.toDouble(), bpm.clamp(50.0, 160.0));
    }).toList();
  }

  List<FlSpot> _getRiskScoreSpots(List<EcgRecordModel> filtered) {
    if (filtered.isEmpty) return [];
    return filtered.asMap().entries.map((e) {
      return FlSpot(e.key.toDouble(), (e.value.riskPercentage ?? 0).clamp(0.0, 100.0));
    }).toList();
  }

  List<RiskMovement> _calculateMovements(List<EcgRecordModel> filtered) {
    if (filtered.length < 2) return [];

    final moves = <RiskMovement>[];
    for (int i = 1; i < filtered.length; i++) {
      final curr = filtered[i].riskPercentage ?? 0;
      final prev = filtered[i - 1].riskPercentage ?? 0;
      final diff = curr - prev;
      if (diff.abs() >= 4.0) {
        moves.add(RiskMovement(diff < 0 ? 'Noticeable improvement' : 'Risk increased', diff));
      }
    }
    return moves;
  }
}