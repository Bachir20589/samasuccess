import 'dart:async';

import 'package:flutter/material.dart';

import '../brand.dart';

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
    final theme = Theme.of(context);
    final running = _timer != null;
    final total = (_left.inMilliseconds / 1000).ceil();
    final hh = total ~/ 3600;
    final mm = ((total % 3600) ~/ 60).toString().padLeft(2, '0');
    final ss = (total % 60).toString().padLeft(2, '0');
    final time = hh > 0 ? '$hh:$mm:$ss' : '$mm:$ss';
    return Scaffold(
      appBar: AppBar(title: const Text('Concentration')),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Container(
                width: 260,
                height: 260,
                padding: const EdgeInsets.all(14),
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [green, navy],
                  ),
                  boxShadow: [
                    BoxShadow(color: Color(0x5516A34A), blurRadius: 40),
                  ],
                ),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Positioned.fill(
                      child: CircularProgressIndicator(
                        value: running ? total / (_minutes * 60) : 1,
                        strokeWidth: 14,
                        strokeCap: StrokeCap.round,
                        color: yellow,
                        backgroundColor: Colors.white24,
                      ),
                    ),
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(time,
                            style: theme.textTheme.displayMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: Colors.white)),
                        Text(running ? 'Reste concentré' : 'Prêt ?',
                            style: const TextStyle(color: Colors.white)),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                alignment: WrapAlignment.center,
                children: [
                  for (final m in [15, 25, 45, 60, 90])
                    ChoiceChip(
                      label: Text(m == 90 ? '1 h 30' : '$m min'),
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
              FilledButton.icon(
                onPressed: running ? _stop : _start,
                icon: Icon(running ? Icons.stop : Icons.play_arrow),
                label: Text(running ? 'Arrêter' : 'Démarrer'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
