import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:aditya_crypto/core/constants/constants.dart';
import 'package:aditya_crypto/features/home/data/data_source/websocket_service.dart';
import 'package:aditya_crypto/features/home/data/model/response/stream_response.dart';
import 'package:flutter/material.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

class WebsocketServiceImpl implements WebsocketService{

  // final WebSocketChannel _webSocketChannel;
  //
  // WebsocketServiceImpl({required WebSocketChannel webSocketChannel}) :
  //       _webSocketChannel = webSocketChannel;

  WebSocketChannel? _webSocketChannel;

  WebSocketChannel _createChannel(){
    final wsUrl = Uri.parse(baseUrl);
    final websocketInstance = WebSocketChannel.connect(wsUrl);
    return websocketInstance;
  }

  @override
  Future<void> closeStream() async {
    _webSocketChannel?.sink.close();
    debugPrint("WEBSOCKET CHANNEL CLOSED CUY!");
  }

  Future<void> initConnection() async {
    debugPrint("websocket_service => INIT CONNECTION!");
    try{
      _webSocketChannel = _createChannel();

      await _webSocketChannel?.ready;
    } on SocketException catch (e){
      debugPrint("SocketException => ${e.message.toString()}");
    } on WebSocketChannelException catch (e){
      debugPrint("WebSocketChannelException => ${e.message.toString()}");
    }
  }

  @override
  StreamSubscription<dynamic> connect({String? action, String? symbols}){

    initConnection();

    _webSocketChannel?.sink.add(
        jsonEncode(
            {
              "action": action,
              "symbols": symbols
            }
        )
    );

    return _webSocketChannel!.stream.listen((data){
      debugPrint("LISTENED => ${data.toString()}");
    });
  }

  @override
  Stream<StreamResponseModel> connect2({String? action, String? symbols, void Function(dynamic p1)? onData}) {

    initConnection();

    _webSocketChannel?.sink.add(
        jsonEncode(
            {
              "action": action,
              "symbols": symbols
            }
        )
    );

    return _webSocketChannel!.stream
        .map<StreamResponseModel>(
            (value) => StreamResponseModel.fromJson(jsonDecode(value))
    );
  }

}