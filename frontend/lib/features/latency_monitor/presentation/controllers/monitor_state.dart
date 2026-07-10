import 'connection_state.dart';

class PingResult {
  final String host;
  final int latency;
  final bool success;

  const PingResult({
    required this.host,
    required this.latency,
    required this.success,
  });
}
class MonitorState {
  final ConnectionStatus connectionStatus;

  final bool isMonitoring;

  final List<PingResult> results;

  final int currentLatency;

  final int minLatency;

  final int maxLatency;

  final double averageLatency;

  const MonitorState({
    required this.connectionStatus,
    required this.isMonitoring,
    required this.results,
    required this.currentLatency,
    required this.minLatency,
    required this.maxLatency,
    required this.averageLatency,
  });

  factory MonitorState.initial() {
    return const MonitorState(
      connectionStatus: ConnectionStatus.disconnected,
      isMonitoring: false,
      results: [],
      currentLatency: 0,
      minLatency: 0,
      maxLatency: 0,
      averageLatency: 0,
    );
  }

  MonitorState copyWith({
    ConnectionStatus? connectionStatus,
    bool? isMonitoring,
    List<PingResult>? results,
    int? currentLatency,
    int? minLatency,
    int? maxLatency,
    double? averageLatency,
  }) {
    return MonitorState(
      connectionStatus:
          connectionStatus ?? this.connectionStatus,
      isMonitoring:
          isMonitoring ?? this.isMonitoring,
      results:
          results ?? this.results,
      currentLatency:
          currentLatency ?? this.currentLatency,
      minLatency:
          minLatency ?? this.minLatency,
      maxLatency:
          maxLatency ?? this.maxLatency,
      averageLatency:
          averageLatency ?? this.averageLatency,
    );
  }
}