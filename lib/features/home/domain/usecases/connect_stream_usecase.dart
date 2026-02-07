import 'package:aditya_crypto/core/base_usecase.dart';
import 'package:aditya_crypto/features/home/data/model/request/stream_request.dart';
import 'package:aditya_crypto/features/home/domain/entity/stream_response_entity.dart';
import 'package:aditya_crypto/features/home/domain/repository/stream_repository.dart';

class ConnectStreamUseCase extends BaseStreamUseCase<StreamResponseEntity, StreamRequest>{

  final StreamRepository _streamRepository;

  ConnectStreamUseCase({required StreamRepository streamRepository})
      : _streamRepository = streamRepository;

  @override
  Stream<StreamResponseEntity> call(StreamRequest params) {
    return _streamRepository.connect2(
        action: params.action,
        symbols: params.symbols,
        onData: params.onData
    );
  }
}