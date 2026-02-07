import 'package:aditya_crypto/config/app_bindings.dart';
import 'package:aditya_crypto/core/app.dart';
import 'package:aditya_crypto/core/applifecycle_listener.dart';
import 'package:flutter/material.dart';

Future<void> main() async {
  WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  await initBindings();
  runApp(const AppLifeCycleListener(child: App()));
}
