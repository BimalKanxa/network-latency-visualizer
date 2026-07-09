import 'package:flutter/material.dart';

class MonitorPage extends StatelessWidget {
  const MonitorPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Network Latency Visualizer"),
      ),
      body: const Center(
        child: Text(
          "Sprint 1 Complete 🚀",
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}