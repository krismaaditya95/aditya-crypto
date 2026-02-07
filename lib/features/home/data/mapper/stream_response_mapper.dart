import 'package:aditya_crypto/features/home/data/model/response/stream_response.dart';
import 'package:aditya_crypto/features/home/domain/entity/stream_response_entity.dart';

class StreamResponseMapper{
  static StreamResponseEntity toEntity(StreamResponseModel model) => StreamResponseEntity(
      s: model.s,
      p: model.p,
      q: model.q,
      dc: model.dc,
      dd: model.dd,
      t: model.t
  );
}