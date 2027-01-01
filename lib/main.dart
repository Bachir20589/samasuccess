import 'package:flutter/material.dart';

import 'screens/home_screen.dart';
import 'store.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final store = await Store.load();
  runApp(SamaSuccessApp(store: store));
}

class SamaSuccessApp extends StatelessWidget {
  const SamaSuccessApp({super.key, required this.store});

  final Store store;

  ThemeData _theme(Brightness b) {
    final dark = b == Brightness.dark;
    final scheme = ColorScheme.fromSeed(
      seedColor: const Color(0xFF16A34A),
      brightness: b,
    ).copyWith(
      surface: dark ? const Color(0xFF0B1220) : const Color(0xFFF5F7FB),
      surfaceContainerHigh: dark ? const Color(0xFF172343) : Colors.white,
      primary: dark ? const Color(0xFF34D36B) : const Color(0xFF15803D),
      onPrimary: dark ? const Color(0xFF062B14) : Colors.white,
      secondaryContainer:
          dark ? const Color(0xFF1E4D3A) : const Color(0xFFD1FADF),
    );
    return ThemeData(
      useMaterial3: true,
      fontFamily: 'Poppins',
      colorScheme: scheme,
      scaffoldBackgroundColor: scheme.surface,
      navigationBarTheme:
          NavigationBarThemeData(backgroundColor: scheme.surface),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size(140, 48),
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14)),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SamaSuccess',
      debugShowCheckedModeBanner: false,
      theme: _theme(Brightness.light),
      darkTheme: _theme(Brightness.dark),
      home: HomeScreen(store: store),
    );
  }
}
