import 'package:aditya_crypto/core/base_usecase.dart';
import 'package:aditya_crypto/features/home/domain/repository/stream_repository.dart';

class CloseStreamUseCase extends BaseCloseUseCase<void>{

  final StreamRepository _streamRepository;

  CloseStreamUseCase({required StreamRepository streamRepository})
      : _streamRepository = streamRepository;

  @override
  Future<void> call() {
    return _streamRepository.closeStream();
  }
}