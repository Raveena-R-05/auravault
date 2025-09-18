import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'router.dart';
import 'state/app_state.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const AuraVaultApp());
}

class AuraVaultApp extends StatelessWidget {
  const AuraVaultApp({super.key});

  @override
  Widget build(BuildContext context) {
    return AppStateProvider(
      appState: AppState(),
      child: Builder(
        builder: (context) {
          final appState = AppStateProvider.of(context);
          final router = createRouter(appState);
          return MaterialApp.router(
            title: 'Auravault',
            debugShowCheckedModeBanner: false,
            themeMode: appState.themeMode,
            theme: buildTheme(Brightness.light, GoogleFonts.manropeTextTheme),
            darkTheme: buildTheme(Brightness.dark, GoogleFonts.manropeTextTheme),
            routerConfig: router,
          );
        },
      ),
    );
  }
}


