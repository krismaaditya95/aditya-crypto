import 'dart:ffi';

import 'package:aditya_crypto/features/home/data/model/response/chart_data.dart';
import 'package:aditya_crypto/features/home/domain/entity/stream_response_entity.dart';
import 'package:aditya_crypto/features/home/presentation/bloc/home_bloc.dart';
import 'package:aditya_crypto/features/home/presentation/bloc/home_state.dart';
import 'package:aditya_crypto/features/home/presentation/screen/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

// class MainChart extends StatelessWidget {
//
//   final StreamResponseEntity eth;
//   final List<ChartData> chartDataETH;
//   final List<ChartData> chartDataBTC;
//
//   const MainChart({
//     super.key,
//     required this.eth,
//     required this.chartDataETH,
//     required this.chartDataBTC
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     ChartSeriesController? chartSeriesController;
//     List<ChartData> chartDataETHNew = [];
//
//     return BlocListener<HomeBloc, HomeState>(
//       listenWhen: (prev, curr){
//         return curr is SecondElapsed;
//       },
//       listener: (BuildContext context, HomeState state) {
//         if(chartDataETH.length > 20){
//           chartDataETH.removeAt(0);
//           chartSeriesController?.updateDataSource(
//             addedDataIndexes: <int>[chartDataETH.length -1],
//             removedDataIndexes: <int>[0]
//           );
//         }else{
//           chartSeriesController?.updateDataSource(
//               addedDataIndexes: <int>[chartDataETH.length -1],
//           );
//         }
//
//       },
//       child: Column(
//         children: [
//           Padding(
//             padding: const EdgeInsets.all(14.0),
//             child: SfCartesianChart(
//
//               backgroundColor: Colors.black45,
//               enableAxisAnimation: true,
//               selectionType: SelectionType.series,
//
//               // primaryXAxis: CategoryAxis(),
//               // Chart title
//               title: ChartTitle(text: eth.s.toString()),
//               // Enable legend
//               legend: Legend(isVisible: true),
//               // Enable tooltip
//               tooltipBehavior: TooltipBehavior(enable: true),
//               series: <SplineSeries<ChartData, double>>[
//                 SplineSeries<ChartData, double>(
//                   animationDuration: 0,
//                   onRendererCreated: (controller){
//                     chartSeriesController = controller;
//                   },
//                   dataSource: chartDataETH,
//                   xValueMapper: (ChartData data, _) => data.second,
//                   yValueMapper: (ChartData data, _) => data.p,
//                   name: 'Price',
//                   // Enable data label
//                   dataLabelSettings: DataLabelSettings(
//                       isVisible: true
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

class MainChart extends StatefulWidget {

  final StreamResponseEntity data;
  final CurrencyType type;

  const MainChart({
    super.key,
    required this.data,
    required this.type
  });

  @override
  State<MainChart> createState() => _MainChartState();
}

class _MainChartState extends State<MainChart> {
  ChartSeriesController? chartSeriesController;
  List<ChartData> chartData = [];
  static const int maxPoints = 13;

  @override
  Widget build(BuildContext context) {
    return BlocListener<HomeBloc, HomeState>(
      listenWhen: (prev, curr){
        return curr is SecondElapsed;
      },
      listener: (BuildContext context, HomeState state) {
        var data = (state as SecondElapsed);

        if (widget.type == CurrencyType.eth){
          if (data.latestETH.p != "0"){
            chartData.add(
                ChartData(
                    data.timeElapsedInSeconds.toDouble(),
                    double.parse(data.latestETH.p.toString())
                )
            );
          }
        }else{
          if (data.latestBTC.p != "0"){
            chartData.add(
                ChartData(
                    data.timeElapsedInSeconds.toDouble(),
                    double.parse(data.latestBTC.p.toString())
                )
            );
          }
        }

        if(chartData.length > maxPoints){
          chartData.removeAt(0);
          chartSeriesController?.updateDataSource(
              addedDataIndexes: <int>[chartData.length -1],
              removedDataIndexes: <int>[0]
          );
        }else{
          chartSeriesController?.updateDataSource(
            addedDataIndexes: <int>[chartData.length -1],
          );
        }

      },
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(14.0),
            child: SfCartesianChart(
              backgroundColor: Colors.transparent,
              plotAreaBackgroundColor: Colors.transparent,
              // plotAreaBorderWidth: 0,
              primaryXAxis: NumericAxis(
                axisLine: const AxisLine(width: 0),
                majorGridLines: MajorGridLines(width: 0),
                majorTickLines: MajorTickLines(width: 0),
                // intervalType: DateTimeIntervalType.seconds,
                interval: 1,
              ),
              enableAxisAnimation: true,
              selectionType: SelectionType.series,

              // primaryXAxis: CategoryAxis(),
              // Chart title
              title: ChartTitle(text: widget.data.s.toString()),
              // Enable legend
              legend: Legend(isVisible: true),
              // Enable tooltip
              tooltipBehavior: TooltipBehavior(enable: true),
              trackballBehavior: TrackballBehavior(enable: true),
              series: <SplineSeries<ChartData, double>>[
                SplineSeries<ChartData, double>(
                  animationDuration: 0,
                  onRendererCreated: (controller){
                    chartSeriesController = controller;
                  },
                  dataSource: chartData,
                  xValueMapper: (ChartData data, _) => data.second,
                  yValueMapper: (ChartData data, _) => data.p,
                  name: 'Last Price',
                  // Enable data label
                  dataLabelSettings: DataLabelSettings(
                      isVisible: true
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}