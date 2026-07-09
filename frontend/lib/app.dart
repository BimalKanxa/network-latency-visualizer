import 'package:flutter/material.dart';

import 'core/theme/app_theme.dart';
import 'features/latency_monitor/presentation/pages/monitor_page.dart';

class NetworkLatencyVisualizerApp extends StatelessWidget {
  const NetworkLatencyVisualizerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Network Latency Visualizer',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: const MonitorPage(),
    );
  }
}