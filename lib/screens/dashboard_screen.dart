import 'package:flutter/material.dart';

import '../store.dart';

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
    final colors = theme.colorScheme;
    return Scaffold(
      appBar: AppBar(title: const Text('SamaSuccess')),
      body: ListenableBuilder(
        listenable: store,
        builder: (context, _) {
          final total = store.tasks.length;
          final done = store.tasks.where((t) => t.done).length;
          final todo = store.tasks.where((t) => !t.done).toList();
          return Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 600),
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  Text('Planifie. Concentre-toi. Réussis.',
                      style: theme.textTheme.titleMedium),
                  const SizedBox(height: 16),
                  Card(
                    color: colors.primaryContainer,
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            total == 0
                                ? 'Aucune tâche pour le moment'
                                : 'Tâches terminées : $done sur $total',
                            style: theme.textTheme.titleLarge
                                ?.copyWith(color: colors.onPrimaryContainer),
                          ),
                          const SizedBox(height: 12),
                          LinearProgressIndicator(
                            value: total == 0 ? 0 : done / total,
                            minHeight: 10,
                            borderRadius: BorderRadius.circular(5),
                          ),
                          const SizedBox(height: 16),
                          FilledButton.icon(
                            onPressed: () => onOpenTab(3),
                            icon: const Icon(Icons.play_arrow),
                            label: const Text('Démarrer une session'),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text('À faire', style: theme.textTheme.titleMedium),
                  if (todo.isEmpty)
                    ListTile(
                      leading: const Icon(Icons.add_task),
                      title: Text(total == 0
                          ? 'Ajoute ta première tâche'
                          : 'Tout est terminé, bravo !'),
                      onTap: () => onOpenTab(1),
                    ),
                  for (final t in todo.take(3))
                    CheckboxListTile(
                      value: false,
                      onChanged: (_) => store.toggle(t),
                      title: Text(t.title),
                      subtitle: Text('${t.minutes} min'),
                    ),
                  if (todo.length > 3)
                    TextButton(
                      onPressed: () => onOpenTab(1),
                      child: Text('Voir les ${todo.length} tâches à faire'),
                    ),
                  const SizedBox(height: 16),
                  Text('Objectifs', style: theme.textTheme.titleMedium),
                  if (store.goals.isEmpty)
                    ListTile(
                      leading: const Icon(Icons.flag_outlined),
                      title: const Text('Définis ton premier objectif'),
                      onTap: () => onOpenTab(2),
                    ),
                  for (final g in store.goals)
                    ListTile(
                      title: Text(g.title),
                      subtitle:
                          LinearProgressIndicator(value: store.progress(g)),
                      trailing: Text('${(store.progress(g) * 100).round()} %'),
                      onTap: () => onOpenTab(2),
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
