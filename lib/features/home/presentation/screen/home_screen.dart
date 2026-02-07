import 'package:aditya_crypto/config/app_bindings.dart';
import 'package:aditya_crypto/features/home/presentation/bloc/home_bloc.dart';
import 'package:aditya_crypto/features/home/presentation/bloc/home_event.dart';
import 'package:aditya_crypto/features/home/presentation/bloc/home_state.dart';
import 'package:aditya_crypto/features/home/presentation/widget/chart.dart';
import 'package:aditya_crypto/features/home/presentation/widget/watchlist_datatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

enum CurrencyType { eth, btc }

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<HomeBloc>()..add(GetDataEvent()),
      child: Scaffold(
        appBar: AppBar(
          title: Text('ADITYA CRYPTO'),
        ),
        body: BlocBuilder<HomeBloc, HomeState>(
            builder: (ctx, state){
              if (state is SecondElapsed){
                var eth = state.latestETH;
                var btc = state.latestBTC;

                if (eth == null || btc == null){
                  return const CircularProgressIndicator();
                }else{
                  // eth = state.data;

                  return RefreshIndicator(
                    displacement: 8.0,
                    onRefresh: () async {

                    },
                    child: SingleChildScrollView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      child: Column(
                        mainAxisSize: MainAxisSize.max,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          MainChart(
                            data: eth,
                            type: CurrencyType.eth,
                          ),

                          MainChart(
                            data: btc,
                            type: CurrencyType.btc,
                          ),

                          Padding(
                            padding: const EdgeInsets.all(14.0),
                            child: Text("Watchlist"),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(14.0),
                            child: WatchlistDatatable(
                              eth: eth,
                              btc: btc,
                            ),
                          )
                        ],
                      ),
                    ),
                  );
                }
              }

              return const CircularProgressIndicator();
            }
        ),
      ),
    );
  }
}
