import 'package:aditya_crypto/features/home/data/model/response/chart_data.dart';
import 'package:aditya_crypto/features/home/domain/entity/stream_response_entity.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

abstract class HomeEvent {

}

class GetDataEvent extends HomeEvent {

}

class DataReceivedEvent extends HomeEvent {
  final StreamResponseEntity data;
  DataReceivedEvent(this.data);
}

class PausedEvent extends HomeEvent { }

class ResumedEvent extends HomeEvent { }

// class OnTickEvent extends HomeEvent {
//   final int timeElapsed;
//   final StreamResponseEntity data;
//   OnTickEvent(this.timeElapsed, this.data);
// }

class OnTickEvent extends HomeEvent {
  final int timeElapsed;
  final StreamResponseEntity latestETH;
  final StreamResponseEntity latestBTC;
  OnTickEvent(
      this.timeElapsed,
      this.latestETH,
      this.latestBTC
      );
}

// class OnTickEvent extends HomeEvent {
//   final int timeElapsed;
//   final StreamResponseEntity latestETH;
//   final StreamResponseEntity latestBTC;
//   final List<ChartData> chartDataETH;
//   final List<ChartData> chartDataBTC;
//   OnTickEvent(
//       this.timeElapsed,
//       this.latestETH,
//       this.latestBTC,
//       this.chartDataETH,
//       this.chartDataBTC);
// }

// class OnTickEvent extends HomeEvent {
//   final int timeElapsed;
//   final StreamResponseEntity latestETH;
//   final StreamResponseEntity latestBTC;
//   final List<ChartData> chartDataETH;
//   final List<ChartData> chartDataBTC;
//   final ChartSeriesController chartSeriesController;
//
//   OnTickEvent(
//       this.timeElapsed,
//       this.latestETH,
//       this.latestBTC,
//       this.chartDataETH,
//       this.chartDataBTC,
//       this.chartSeriesController
//       );
// }