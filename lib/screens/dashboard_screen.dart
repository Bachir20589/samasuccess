import 'package:flutter/material.dart';

import '../brand.dart';
import '../store.dart';
import '../widgets.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({
    super.key,
    required this.store,
    required this.onOpenTab,
  });

  final Store store;
  final ValueChanged<int> onOpenTab;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.asset('assets/emblem.png', width: 36, height: 36),
            ),
            const SizedBox(width: 10),
            const Text('SamaSuccess',
                style: TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
      ),
      body: ListenableBuilder(
        listenable: store,
        builder: (context, _) {
          final total = store.tasks.length;
          final done = store.tasks.where((t) => t.done).length;
          final todo = store.tasks.where((t) => !t.done).toList();
          final minutes = todo.fold<int>(0, (sum, t) => sum + t.minutes);
          return Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 600),
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  Text(
                      'Bienvenue dans SamaSuccess, là où tes ambitions peuvent devenir des réussites, inchallah ! 🚀',
                      textAlign: TextAlign.center,
                      style: theme.textTheme.headlineSmall
                          ?.copyWith(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 6),
                  const SizedBox(height: 4),
                  const Slogan(),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [green, navy],
                      ),
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            SizedBox(
                              width: 88,
                              height: 88,
                              child: Stack(
                                alignment: Alignment.center,
                                children: [
                                  Positioned.fill(
                                    child: CircularProgressIndicator(
                                      value: total == 0 ? 0 : done / total,
                                      strokeWidth: 9,
                                      strokeCap: StrokeCap.round,
                                      color: Colors.white,
                                      backgroundColor: Colors.white24,
                                    ),
                                  ),
                                  Text(
                                    '${total == 0 ? 0 : (done * 100 / total).round()} %',
                                    style: theme.textTheme.titleLarge
                                        ?.copyWith(color: Colors.white),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 20),
                            Expanded(
                              child: Text(
                                total == 0
                                    ? 'Prêt à commencer ?'
                                    : 'Tâches terminées : $done sur $total',
                                style: theme.textTheme.titleLarge?.copyWith(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        SizedBox(
                          width: double.infinity,
                          child: FilledButton.icon(
                            style: FilledButton.styleFrom(
                              backgroundColor: Colors.white,
                              foregroundColor: navy,
                            ),
                            onPressed: () => onOpenTab(3),
                            icon: const Icon(Icons.play_arrow),
                            label: const Text('Démarrer une session'),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      _Stat(Icons.pending_actions, '${todo.length}',
                          'à faire', const Color(0xFFF59E0B)),
                      const SizedBox(width: 10),
                      _Stat(Icons.schedule, '$minutes', 'min prévues',
                          const Color(0xFF38BDF8)),
                      const SizedBox(width: 10),
                      _Stat(Icons.flag, '${store.goals.length}', 'objectifs',
                          const Color(0xFFF472B6)),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Text('À faire', style: theme.textTheme.titleMedium),
                  if (todo.isEmpty)
                    Tile(child: ListTile(
                      leading: const Icon(Icons.add_task),
                      title: Text(total == 0
                          ? 'Ajoute ta première tâche'
                          : 'Tout est terminé, bravo !'),
                      onTap: () => onOpenTab(1),
                    )),
                  for (final t in todo.take(3))
                    Tile(child: CheckboxListTile(
                      value: false,
                      onChanged: (_) => store.toggle(t),
                      title: Text(t.title),
                      subtitle: Text('${t.minutes} min'),
                    )),
                  if (todo.length > 3)
                    TextButton(
                      onPressed: () => onOpenTab(1),
                      child: Text('Voir les ${todo.length} tâches à faire'),
                    ),
                  const SizedBox(height: 16),
                  Text('Objectifs', style: theme.textTheme.titleMedium),
                  if (store.goals.isEmpty)
                    Tile(child: ListTile(
                      leading: const Icon(Icons.flag_outlined),
                      title: const Text('Définis ton premier objectif'),
                      onTap: () => onOpenTab(2),
                    )),
                  for (final g in store.goals)
                    Tile(child: ListTile(
                      title: Text(g.title),
                      subtitle:
                          LinearProgressIndicator(value: store.progress(g)),
                      trailing: Text('${(store.progress(g) * 100).round()} %'),
                      onTap: () => onOpenTab(2),
                    )),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat(this.icon, this.value, this.label, this.color);

  final IconData icon;
  final String value;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: color.withAlpha(36),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Column(
          children: [
            Icon(icon, color: color),
            const SizedBox(height: 6),
            Text(value,
                style: theme.textTheme.titleLarge
                    ?.copyWith(fontWeight: FontWeight.bold)),
            Text(label, style: theme.textTheme.bodySmall),
          ],
        ),
      ),
    );
  }
}
