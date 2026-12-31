import 'package:flutter/material.dart';
import 'app.dart';
import 'providers/app_state.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final appState = AppState();
  await appState.load();
  runApp(RefundiaApp(appState: appState));
}
