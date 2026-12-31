import 'dart:async';

import 'package:flutter/material.dart';

/// Minuteur seul : le blocage réel des applications viendra en natif.
class FocusScreen extends StatefulWidget {
  const FocusScreen({super.key});

  @override
  State<FocusScreen> createState() => _FocusScreenState();
}

class _FocusScreenState extends State<FocusScreen> {
  int _minutes = 25;
  DateTime? _end;
  Timer? _timer;
  Duration _left = const Duration(minutes: 25);

  void _start() {
    // On compare à l'heure de fin : le compte reste juste après une mise en veille.
    _end = DateTime.now().add(Duration(minutes: _minutes));
    _timer = Timer.periodic(const Duration(seconds: 1), (_) => _tick());
    setState(() => _left = Duration(minutes: _minutes));
  }

  void _tick() {
    final left = _end!.difference(DateTime.now());
    if (left <= Duration.zero) {
      _stop();
      ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Session terminée. Bravo !')));
    } else {
      setState(() => _left = left);
    }
  }

  void _stop() {
    _timer?.cancel();
    setState(() {
      _timer = null;
      _left = Duration(minutes: _minutes);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final running = _timer != null;
    final total = (_left.inMilliseconds / 1000).ceil();
    final mm = (total ~/ 60).toString().padLeft(2, '0');
    final ss = (total % 60).toString().padLeft(2, '0');
    return Scaffold(
      appBar: AppBar(title: const Text('Concentration')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('$mm:$ss', style: Theme.of(context).textTheme.displayLarge),
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              children: [
                for (final m in [15, 25, 45, 60])
                  ChoiceChip(
                    label: Text('$m min'),
                    selected: _minutes == m,
                    onSelected: running
                        ? null
                        : (_) => setState(() {
                              _minutes = m;
                              _left = Duration(minutes: m);
                            }),
                  ),
              ],
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: running ? _stop : _start,
              child: Text(running ? 'Arrêter' : 'Démarrer'),
            ),
          ],
        ),
      ),
    );
  }
}
