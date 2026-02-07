import 'package:aditya_crypto/core/constants/constants.dart';
import 'package:aditya_crypto/core/websocket_client.dart';
import 'package:aditya_crypto/features/home/data/data_source/websocket_service.dart';
import 'package:aditya_crypto/features/home/data/data_source/websocket_service_impl.dart';
import 'package:aditya_crypto/features/home/data/repository/stream_repository_impl.dart';
import 'package:aditya_crypto/features/home/domain/repository/stream_repository.dart';
import 'package:aditya_crypto/features/home/domain/usecases/close_stream_usecase.dart';
import 'package:aditya_crypto/features/home/domain/usecases/connect_stream_usecase.dart';
import 'package:aditya_crypto/features/home/presentation/bloc/home_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

GetIt getIt = GetIt.instance;

Future<void> initBindings() async {

  WebSocketChannel webSocketChannel(){
    var wsUrl = Uri.parse(baseUrl);
    final websocketInstance = WebSocketChannel.connect(wsUrl);
    return websocketInstance;
  }

  // WebSocketChannel
  // getIt.registerSingleton<WebSocketChannel>(webSocketChannel());

  // WebSocketService
  // getIt.registerSingleton<WebsocketService>(WebsocketServiceImpl(webSocketChannel: getIt()));
  getIt.registerSingleton<WebsocketService>(WebsocketServiceImpl());

  // StreamRepository
  getIt.registerSingleton<StreamRepository>(StreamRepositoryImpl(websocketService: getIt()));

  // CONNECT STREAM USECASE
  getIt.registerSingleton<ConnectStreamUseCase>(ConnectStreamUseCase(streamRepository: getIt()));

  // CLOSE STREAM USECASE
  getIt.registerSingleton<CloseStreamUseCase>(CloseStreamUseCase(streamRepository: getIt()));

  // getIt.registerFactory(() => HomeBloc(getIt(), getIt(), getIt()));
  // getIt.registerFactory(() => HomeBloc(getIt(), getIt()));
  // getIt.registerSingleton<HomeBloc>(HomeBloc(getIt(), getIt(), getIt()));
  getIt.registerSingleton<HomeBloc>(HomeBloc(getIt(), getIt()));
}