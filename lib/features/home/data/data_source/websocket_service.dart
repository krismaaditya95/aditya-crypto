import 'dart:async';

import 'package:aditya_crypto/features/home/data/model/response/stream_response.dart';

abstract class WebsocketService{

  StreamSubscription<dynamic> connect({
    String? action,
    String? symbols
  });

  Stream<StreamResponseModel> connect2({
    String? action,
    String? symbols,
    void Function(dynamic)? onData
  });

  Future<void> closeStream() async{}
}