import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class TrendChartCard extends StatelessWidget {
  final String title;
  final Color color;
  final List<FlSpot> spots;
  final double minY;
  final double maxY;
  final String unit;
  final String noDataText;

  const TrendChartCard({
    super.key,
    required this.title,
    required this.color,
    required this.spots,
    required this.minY,
    required this.maxY,
    required this.unit,
    required this.noDataText,
  });

  @override
  Widget build(BuildContext context) {
    final hasData = spots.isNotEmpty;

    return Container(
      height: 220,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.07), blurRadius: 14, offset: const Offset(0, 6)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Color(0xFF1B4332)),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: hasData
                ? LineChart(
                    LineChartData(
                      minX: 0,
                      maxX: (spots.length - 1).toDouble().clamp(1, double.infinity),
                      minY: minY,
                      maxY: maxY,
                      gridData: FlGridData(show: true, horizontalInterval: (maxY - minY) / 5),
                      borderData: FlBorderData(show: false),
                      lineBarsData: [
                        LineChartBarData(
                          spots: spots,
                          isCurved: true,
                          color: color,
                          barWidth: 2.8,
                          belowBarData: BarAreaData(show: true, color: color.withOpacity(0.18)),
                          dotData: const FlDotData(show: false),
                        ),
                      ],
                      lineTouchData: LineTouchData(
                        enabled: true,
                        touchTooltipData: LineTouchTooltipData(
                          getTooltipColor: (_) => Colors.black.withOpacity(0.75),
                          getTooltipItems: (touchedSpots) => touchedSpots.map((s) {
                            return LineTooltipItem(
                              '${s.y.toStringAsFixed(1)} $unit',
                              const TextStyle(color: Colors.white, fontSize: 13),
                            );
                          }).toList(),
                        ),
                      ),
                    ),
                  )
                : Center(child: Text(noDataText, style: TextStyle(color: Colors.grey.shade600))),
          ),
        ],
      ),
    );
  }
}
