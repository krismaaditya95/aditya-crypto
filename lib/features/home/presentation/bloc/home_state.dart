
import 'dart:async';

import 'package:aditya_crypto/features/home/data/model/response/chart_data.dart';
import 'package:aditya_crypto/features/home/domain/entity/stream_response_entity.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

abstract class HomeState {
  final String pageTitle = "Home";
  // late Stream<StreamResponseEntity> broadcastStream;
  // late Timer timer;
  // List<StreamResponseEntity> responseEntityList = [];
}

class DataInitial extends HomeState {

}

class DataLoading extends HomeState { }

class DataLoaded extends HomeState {
  // v2
  final StreamResponseEntity data;
  DataLoaded({required this.data});
}

class DataError extends HomeState {
  final String message;
  DataError(this.message);
}

// class SecondElapsed extends HomeState {
//   final int timeElapsedInSeconds;
//   final StreamResponseEntity data;
//   SecondElapsed({required this.timeElapsedInSeconds, required this.data});
// }

class SecondElapsed extends HomeState {
  final int timeElapsedInSeconds;
  final StreamResponseEntity latestETH;
  final StreamResponseEntity latestBTC;
  SecondElapsed({
    required this.timeElapsedInSeconds,
    required this.latestETH,
    required this.latestBTC
  });
}

// class SecondElapsed extends HomeState {
//   final int timeElapsedInSeconds;
//   final StreamResponseEntity latestETH;
//   final StreamResponseEntity latestBTC;
//   final List<ChartData> chartDataETH;
//   final List<ChartData> chartDataBTC;
//
//   SecondElapsed({
//     required this.timeElapsedInSeconds,
//     required this.latestETH,
//     required this.latestBTC,
//     required this.chartDataETH,
//     required this.chartDataBTC
//   });
// }

// class SecondElapsed extends HomeState {
//   final int timeElapsedInSeconds;
//   final StreamResponseEntity latestETH;
//   final StreamResponseEntity latestBTC;
//   final List<ChartData> chartDataETH;
//   final List<ChartData> chartDataBTC;
//   final ChartSeriesController chartSeriesController;
//
//   SecondElapsed({
//     required this.timeElapsedInSeconds,
//     required this.latestETH,
//     required this.latestBTC,
//     required this.chartDataETH,
//     required this.chartDataBTC,
//     required this.chartSeriesController
//   });
// }