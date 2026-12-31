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

  ThemeData _theme(Brightness b) => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0F766E),
          brightness: b,
        ),
      );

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
