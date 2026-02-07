
import 'package:aditya_crypto/config/app_bindings.dart';
import 'package:aditya_crypto/features/home/presentation/bloc/home_bloc.dart';
import 'package:aditya_crypto/features/home/presentation/bloc/home_event.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AppLifeCycleListener extends StatefulWidget {
  final Widget child;

  const AppLifeCycleListener({super.key, required this.child});

  @override
  State<AppLifeCycleListener> createState() => _AppLifeCycleListenerState();
}

class _AppLifeCycleListenerState extends State<AppLifeCycleListener> with WidgetsBindingObserver{

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    super.dispose();
    WidgetsBinding.instance.removeObserver(this);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);

    final bloc = getIt<HomeBloc>();
    // final bloc = context.read<HomeBloc>();

    //  || state == AppLifecycleState.detached
    if (state == AppLifecycleState.paused || state == AppLifecycleState.inactive){
      bloc.add(PausedEvent());
    }

    if (state == AppLifecycleState.resumed){
      bloc.add(ResumedEvent());
    }
  }


  @override
  Widget build(BuildContext context) {
    return widget.child;
  }
}
