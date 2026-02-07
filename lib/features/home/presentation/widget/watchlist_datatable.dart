import 'package:aditya_crypto/config/app_theme.dart';
import 'package:aditya_crypto/features/home/domain/entity/stream_response_entity.dart';
import 'package:flutter/material.dart';

class WatchlistDatatable extends StatelessWidget {

  final StreamResponseEntity eth;
  final StreamResponseEntity btc;

  const WatchlistDatatable({
    super.key,
    required this.eth,
    required this.btc
  });

  @override
  Widget build(BuildContext context) {
    return DataTable(
        columnSpacing: 20.0,
        border: TableBorder.symmetric(
          outside: BorderSide(
            width: 1.0,
            color: AppThemes.cEEEEEE,
            style: BorderStyle.solid
          ),
          // style:
        ),
        columns: [
          DataColumn(label: Text("Symbol")),
          DataColumn(label: Text("Last")),
          DataColumn(label: Text("Chg")),
          DataColumn(label: Text("Chg%")),
        ],
        rows: [
          DataRow(cells: [
            DataCell(Text(eth.s.toString())),
            DataCell(Text("${double.parse(double.parse(eth.p ?? "0").toStringAsFixed(2))}")),
            DataCell(Text("${double.parse(double.parse(eth.dd ?? "0").toStringAsFixed(2))}")),
            DataCell(Text("${double.parse(double.parse(eth.dc ?? "0").toStringAsFixed(2))}%")),
          ]),
          DataRow(cells: [
            DataCell(Text(btc.s.toString())),
            DataCell(Text("${double.parse(double.parse(btc.p ?? "0").toStringAsFixed(2))}")),
            DataCell(Text("${double.parse(double.parse(btc.dd ?? "0").toStringAsFixed(2))}")),
            DataCell(Text("${double.parse(double.parse(btc.dc ?? "0").toStringAsFixed(2))}%")),
          ]),
        ]
    );
  }
}
