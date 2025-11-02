import 'dart:convert';
import 'package:web_socket_channel/web_socket_channel.dart';

class CommunityWebSocket {
  final _channel = WebSocketChannel.connect(
    Uri.parse('wss://kisaan-dost-community.up.railway.app/ws'),
  );

  void listenUpdates(Function(Map<String, dynamic>) onData) {
    _channel.stream.listen((message) {
      final data = jsonDecode(message);
      onData(data);
    });
  }

  void dispose() {
    _channel.sink.close();
  }
}
