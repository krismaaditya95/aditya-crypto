import 'package:aditya_crypto/core/constants/constants.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

class WebSocketClient{
  WebSocketChannel webSocketChannel(){
    var wsUrl = Uri.parse(baseUrl);
    final websocketInstance = WebSocketChannel.connect(wsUrl);
    return websocketInstance;
  }
}