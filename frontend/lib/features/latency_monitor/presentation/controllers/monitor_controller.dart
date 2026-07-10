import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/ws_constants.dart';
import '../../data/services/websocket_service.dart';
import 'connection_state.dart';
import 'monitor_state.dart';

final monitorProvider = NotifierProvider<MonitorController, MonitorState>(
  MonitorController.new,
);

class MonitorController extends Notifier<MonitorState> {
  final WebSocketService _service = WebSocketService();

  StreamSubscription? _subscription;

  @override
  MonitorState build() {
    return MonitorState.initial();
  }

  void connect() {
    if (state.connectionStatus == ConnectionStatus.connected ||
        state.connectionStatus == ConnectionStatus.connecting) {
      return;
    }

    state = state.copyWith(connectionStatus: ConnectionStatus.connecting);

    try {
      _service.connect();

      _subscription = _service.stream.listen(
        (message) {
          switch (message.type) {
            case WsMessageType.connected:
              state = state.copyWith(
                connectionStatus: ConnectionStatus.connected,
              );
              break;

            case WsMessageType.pong:
              print("Server: ${message.message}");
              break;

            case WsMessageType.pingResult:
              final payload = message.payload as Map<String, dynamic>;

              final result = PingResult(
                host: payload["host"],
                latency: payload["latency_ms"],
                success: payload["success"],
              );

              final updatedResults = [...state.results, result];

              if (updatedResults.length > 20) {
                updatedResults.removeAt(0);
              }

              state = state.copyWith(results: updatedResults);

              final latencies = updatedResults.map((e) => e.latency).toList();

              final current = latencies.last;

              final min = latencies.reduce((a, b) => a < b ? a : b);

              final max = latencies.reduce((a, b) => a > b ? a : b);

              final avg = latencies.reduce((a, b) => a + b) / latencies.length;

              state = state.copyWith(
                results: updatedResults,
                currentLatency: current,
                minLatency: min,
                maxLatency: max,
                averageLatency: avg,
              );

              break;

            case WsMessageType.error:
              state = state.copyWith(connectionStatus: ConnectionStatus.error);
              break;
          }
        },
        onDone: () {
          state = state.copyWith(
            connectionStatus: ConnectionStatus.disconnected,
            isMonitoring: false,
          );
        },
        onError: (_) {
          state = state.copyWith(
            connectionStatus: ConnectionStatus.error,
            isMonitoring: false,
          );
        },
      );
    } catch (e) {
      state = state.copyWith(connectionStatus: ConnectionStatus.error);
    }
  }

  void startMonitoring({required String host, required int interval}) {
    if (state.connectionStatus != ConnectionStatus.connected) {
      return;
    }

    state = state.copyWith(isMonitoring: true, results: []);

    _service.send({
      "type": WsMessageType.startPing,
      "payload": {"host": host, "interval": interval, "count": 0},
    });
  }

  void stopMonitoring() {
    _service.send({"type": WsMessageType.stopPing});

    state = state.copyWith(isMonitoring: false);
  }

  void sendPing() {
    _service.send({"type": WsMessageType.ping});
  }

  void disconnect() {
    _subscription?.cancel();
    _subscription = null;

    _service.disconnect();

    state = MonitorState.initial();
  }
}
