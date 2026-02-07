import 'dart:async';

import 'package:aditya_crypto/features/home/data/model/request/stream_request.dart';
import 'package:aditya_crypto/features/home/data/model/response/chart_data.dart';
import 'package:aditya_crypto/features/home/domain/entity/stream_response_entity.dart';
import 'package:aditya_crypto/features/home/domain/usecases/close_stream_usecase.dart';
import 'package:aditya_crypto/features/home/domain/usecases/connect_stream_usecase.dart';
import 'package:aditya_crypto/features/home/presentation/bloc/home_event.dart';
import 'package:aditya_crypto/features/home/presentation/bloc/home_state.dart';
import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState>{

  final ConnectStreamUseCase connectStreamUseCase;
  final CloseStreamUseCase closeStreamUseCase;
  StreamSubscription? _streamSubscription;
  final List<StreamResponseEntity> _cache = [];
  Timer? _timer;
  StreamResponseEntity? _latestETH;
  StreamResponseEntity? _latestBTC;

  HomeBloc(
      this.connectStreamUseCase,
      this.closeStreamUseCase) : super (DataInitial()) {
    on<GetDataEvent>(_onGetData);
    on<PausedEvent>(_onPaused);
    on<ResumedEvent>(_onResumed);
    on<OnTickEvent>(_onTick);
  }

  Future<void> _onGetData(GetDataEvent event, Emitter emit) async {
    _connectWebSocket();
  }

  Future<void> _onPaused(PausedEvent event, Emitter emit) async {
    debugPrint("home_bloc | _onPaused!");
    _disconnectWebSocket();
  }

  Future<void> _onResumed(ResumedEvent event, Emitter emit) async {
    debugPrint("home_bloc | _onResumed!");
    _connectWebSocket();
  }

  void _onTick(OnTickEvent event, Emitter emit){
    emit(
        SecondElapsed(
            timeElapsedInSeconds: event.timeElapsed,
            latestETH: event.latestETH,
            latestBTC: event.latestBTC
        )
    );
  }

  void _connectWebSocket(){
    debugPrint("home_bloc | _connectWebSocket() dipanggil!");

    if (_streamSubscription != null) return;

    _streamSubscription = connectStreamUseCase.call(
        StreamRequest(
          action: "subscribe",
          symbols: "ETH-USD,BTC-USD",
        )
    ).listen((data){
      // debugPrint("home_bloc | _connectWebSocket | LISTENED => ${data.s.toString()} ; ${data.p.toString()} ; ${data.q.toString()} ; ${data.dc.toString()} ; ${data.dd.toString()} ; ${data.t.toString()}");
      if(data.s == "ETH-USD"){
        _latestETH = data;
      }

      if(data.s == "BTC-USD"){
        _latestBTC = data;
      }
    });

    _timer = Timer.periodic(Duration(seconds: 1), (timer){
      // debugPrint("ON TICK : ${timer.tick} =  ${_latestData?.p}");
      // add(OnTickEvent(timer.tick, _latestData ?? StreamResponseEntity(s: "0", p: "0", q: "0", dc: "0", dd: "0",t: 0)));
      debugPrint("ON TICK : ${timer.tick} = [ETH : ${_latestETH?.p}][BTC : ${_latestBTC?.p}]");

      // if(_chartDataETH.length == 5){
      //   _chartDataETH.removeAt(0);
      //   _chartSeriesController?.updateDataSource(
      //     addedDataIndexes: <int>[_chartDataETH.length -1],
      //     removedDataIndexes: <int>[0]
      //   );
      // }

      // if(_chartDataBTC.length > 5){
      //   _chartDataBTC.removeAt(0);
      // }

      add(
          OnTickEvent(
          timer.tick,
          _latestETH ?? StreamResponseEntity(s: "0", p: "0", q: "0", dc: "0", dd: "0",t: 0),
          _latestBTC ?? StreamResponseEntity(s: "0", p: "0", q: "0", dc: "0", dd: "0",t: 0))
      );

      // add(
      //     OnTickEvent(
      //         timer.tick,
      //         _latestETH ?? StreamResponseEntity(s: "0", p: "0", q: "0", dc: "0", dd: "0",t: 0),
      //         _latestBTC ?? StreamResponseEntity(s: "0", p: "0", q: "0", dc: "0", dd: "0",t: 0),
      //         _chartDataETH,
      //         _chartDataBTC,
      //     )
      // );

    });
  }

  void _disconnectWebSocket() async {
    await _streamSubscription?.cancel();
    _streamSubscription = null;
    _timer?.cancel();
    await closeStreamUseCase.call();
  }

  @override
  Future<void> close() {
    _disconnectWebSocket();
    return super.close();
  }
}