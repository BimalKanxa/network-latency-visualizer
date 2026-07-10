import 'dart:convert';

class WebSocketMessage {
  final String type;
  final dynamic payload;
  final String? message;

  const WebSocketMessage({
    required this.type,
    this.payload,
    this.message,
  });

  factory WebSocketMessage.fromJson(dynamic source) {
    final json = source is String ? jsonDecode(source) : source;

    return WebSocketMessage(
      type: json["type"] ?? "",
      payload: json["payload"],
      message: json["message"],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      "type": type,
      "payload": payload,
      "message": message,
    };
  }

  String toJson() {
    return jsonEncode(toMap());
  }
}