import 'dart:convert';

import 'package:frontend/core/config/app_config.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

import '../models/websocket_message.dart';

class WebSocketService {
  WebSocketChannel? _channel;

  bool get isConnected => _channel != null;

  Stream<WebSocketMessage> get stream {
    return _channel!.stream.map((event) {
      return WebSocketMessage.fromJson(
        jsonDecode(event),
      );
    });
  }

  void connect() {
    _channel = WebSocketChannel.connect(
      Uri.parse(AppConfig.wsUrl),
    );
  }

  void send(Map<String, dynamic> message) {
    _channel?.sink.add(
      jsonEncode(message),
    );
  }

  void disconnect() {
    _channel?.sink.close();
    _channel = null;
  }
}