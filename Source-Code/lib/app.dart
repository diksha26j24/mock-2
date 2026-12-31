import 'package:flutter/material.dart';
import 'providers/app_state.dart';
import 'screens/auth_screen.dart';
import 'screens/main_shell.dart';
import 'screens/splash_screen.dart';
import 'theme/app_theme.dart';

class RefundiaApp extends StatefulWidget {
  const RefundiaApp({super.key, required this.appState});

  final AppState appState;

  @override
  State<RefundiaApp> createState() => _RefundiaAppState();
}

class _RefundiaAppState extends State<RefundiaApp> {
  bool _showSplash = true;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.appState,
      builder: (context, _) {
        return MaterialApp(
          title: 'Refundia',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: widget.appState.isDarkMode ? ThemeMode.dark : ThemeMode.light,
          home: _showSplash
              ? SplashScreen(onFinished: () => setState(() => _showSplash = false))
              : (widget.appState.isLoggedIn
                  ? MainShell(appState: widget.appState)
                  : AuthScreen(appState: widget.appState)),
        );
      },
    );
  }
}
