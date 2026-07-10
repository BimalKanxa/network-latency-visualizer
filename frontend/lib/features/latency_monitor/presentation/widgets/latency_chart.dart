import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../controllers/monitor_state.dart';

class LatencyChart extends StatelessWidget {
  final List<PingResult> results;

  const LatencyChart({super.key, required this.results});

  @override
  Widget build(BuildContext context) {
    if (results.isEmpty) {
      return const Center(
        child: Text(
          "Waiting for first ping...",
          style: TextStyle(fontSize: 16, color: Colors.grey),
        ),
      );
    }

    final maxLatency = results
        .map((e) => e.latency)
        .reduce((a, b) => a > b ? a : b);

    return LineChart(
      LineChartData(
        minY: 0,
        maxY: maxLatency.toDouble() + 10,

        clipData: const FlClipData.all(),

        gridData: FlGridData(
          show: true,
          drawVerticalLine: true,
          horizontalInterval: 10,
          verticalInterval: 5,
        ),

        borderData: FlBorderData(
          show: true,
          border: Border.all(color: Colors.grey.shade700),
        ),

        titlesData: FlTitlesData(
          topTitles: const AxisTitles(),
          rightTitles: const AxisTitles(),

          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 40,
              interval: 50,
            ),
          ),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              interval: 5,
              reservedSize: 24,
              getTitlesWidget: (value, meta) {
                return Text(
                  value.toInt().toString(),
                  style: const TextStyle(fontSize: 10),
                );
              },
            ),
          ),
        ),

        lineBarsData: [
          LineChartBarData(
            spots: List.generate(
              results.length,
              (index) =>
                  FlSpot(index.toDouble(), results[index].latency.toDouble()),
            ),

            isCurved: true,

            curveSmoothness: 0.25,

            barWidth: 3,

            isStrokeCapRound: true,

            color: Colors.greenAccent,

            dotData: const FlDotData(show: false),

            belowBarData: BarAreaData(
              show: true,
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.greenAccent.withOpacity(0.4),
                  Colors.greenAccent.withOpacity(0.05),
                ],
              ),
            ),
          ),
        ],

        lineTouchData: LineTouchData(enabled: true),
      ),
    );
  }
}
