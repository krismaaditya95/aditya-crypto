import 'dart:async';

import 'package:aditya_crypto/features/home/domain/entity/stream_response_entity.dart';

abstract class StreamRepository{

  StreamSubscription<dynamic> connect({
    String? action,
    String? symbols
  });

  Stream<StreamResponseEntity> connect2({
    String? action,
    String? symbols,
    void Function(dynamic)? onData
  });

  Future<void> closeStream() async {}
}