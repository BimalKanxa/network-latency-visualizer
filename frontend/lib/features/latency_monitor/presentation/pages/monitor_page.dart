import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/features/about/presentation/pages/about_page.dart';

import '../controllers/connection_state.dart';
import '../controllers/monitor_controller.dart';
import '../widgets/latency_chart.dart';

class MonitorPage extends ConsumerStatefulWidget {
  const MonitorPage({super.key});

  @override
  ConsumerState<MonitorPage> createState() => _MonitorPageState();
}

class _MonitorPageState extends ConsumerState<MonitorPage> {
  final _hostController = TextEditingController(text: "google.com");

  final _intervalController = TextEditingController(text: "1000");

  @override
  void dispose() {
    _hostController.dispose();
    _intervalController.dispose();
    super.dispose();
  }

  String getStatus(ConnectionStatus status) {
    switch (status) {
      case ConnectionStatus.disconnected:
        return "Disconnected";

      case ConnectionStatus.connecting:
        return "Connecting...";

      case ConnectionStatus.connected:
        return "Connected";

      case ConnectionStatus.error:
        return "Connection Error";
    }
  }

  Color getStatusColor(ConnectionStatus status) {
    switch (status) {
      case ConnectionStatus.connected:
        return Colors.green;

      case ConnectionStatus.connecting:
        return Colors.orange;

      case ConnectionStatus.error:
        return Colors.red;

      case ConnectionStatus.disconnected:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(monitorProvider);

    final latestLatency =
        state.results.isEmpty ? "--" : state.results.last.latency.toString();

    return Scaffold(
     appBar: AppBar(
  title: const Text("PingWatch"),
  centerTitle: true,
  actions: [
    IconButton(
      icon: const Icon(Icons.info_outline),
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => const AboutPage(),
          ),
        );
      },
    ),
  ],
),

    body: SingleChildScrollView(
  padding: const EdgeInsets.all(20),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      /// Connection Status
      Card(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            vertical: 16,
            horizontal: 20,
          ),
          child: Row(
            children: [
              Icon(
                Icons.circle,
                size: 14,
                color: getStatusColor(state.connectionStatus),
              ),
              const SizedBox(width: 10),
              Text(
                getStatus(state.connectionStatus),
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: getStatusColor(state.connectionStatus),
                ),
              ),
            ],
          ),
        ),
      ),

      const SizedBox(height: 20),

      /// Connect Button
      ElevatedButton.icon(
        onPressed: state.connectionStatus == ConnectionStatus.connected
            ? null
            : () {
                ref.read(monitorProvider.notifier).connect();
              },
        icon: const Icon(Icons.link),
        label: const Text("Connect"),
      ),

      const SizedBox(height: 20),

      /// Host
      TextField(
        controller: _hostController,
        decoration: const InputDecoration(
          labelText: "Host",
          border: OutlineInputBorder(),
        ),
      ),

      const SizedBox(height: 15),

      /// Interval
      TextField(
        controller: _intervalController,
        keyboardType: TextInputType.number,
        decoration: const InputDecoration(
          labelText: "Interval (ms)",
          border: OutlineInputBorder(),
        ),
      ),

      const SizedBox(height: 20),

      /// Buttons
      Row(
        children: [
          Expanded(
            child: ElevatedButton.icon(
              onPressed: state.connectionStatus != ConnectionStatus.connected ||
                      state.isMonitoring
                  ? null
                  : () {
                      ref.read(monitorProvider.notifier).startMonitoring(
                            host: _hostController.text.trim(),
                            interval: int.parse(_intervalController.text),
                          );
                    },
              icon: const Icon(Icons.play_arrow),
              label: const Text("Start"),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
              ),
              onPressed: state.isMonitoring
                  ? () {
                      ref.read(monitorProvider.notifier).stopMonitoring();
                    }
                  : null,
              icon: const Icon(Icons.stop),
              label: const Text("Stop"),
            ),
          ),
        ],
      ),

      const SizedBox(height: 30),

      /// Current Latency
      const Text(
        "Current Latency",
        textAlign: TextAlign.center,
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
      ),

      const SizedBox(height: 8),

      Text(
        "$latestLatency ms",
        textAlign: TextAlign.center,
        style: const TextStyle(
          fontSize: 42,
          fontWeight: FontWeight.bold,
        ),
      ),

      const SizedBox(height: 25),

      /// Graph
      SizedBox(
        height: 400,
        child: Card(
          elevation: 4,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: LatencyChart(
              results: state.results,
            ),
          ),
        ),
      ),

      const SizedBox(height: 25),

      const Text(
        "Latest Results",
        style: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 20,
        ),
      ),

      const SizedBox(height: 12),

      if (state.results.isEmpty)
        const Padding(
          padding: EdgeInsets.symmetric(vertical: 30),
          child: Center(
            child: Text(
              "Waiting for first ping...",
            ),
          ),
        )
      else
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: state.results.length,
          itemBuilder: (context, index) {
            final result = state.results.reversed.toList()[index];

            return Card(
              child: ListTile(
                dense: true,
                visualDensity: const VisualDensity(
                  vertical: -2,
                ),
                leading: Icon(
                  result.success
                      ? Icons.check_circle
                      : Icons.cancel,
                  color: result.success
                      ? Colors.green
                      : Colors.red,
                ),
                title: Text(result.host),
                subtitle: Text(
                  result.success
                      ? "Reachable"
                      : "Request Timed Out",
                ),
                trailing: Text(
                  "${result.latency} ms",
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            );
          },
        ),

      const SizedBox(height: 30),
    ],
    ),
  ),
);
  }
}
