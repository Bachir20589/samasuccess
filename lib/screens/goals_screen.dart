import 'package:flutter/material.dart';

import '../brand.dart';
import '../store.dart';
import '../widgets.dart';

class GoalsScreen extends StatelessWidget {
  const GoalsScreen({super.key, required this.store});

  final Store store;

  Future<void> _add(BuildContext context) async {
    var text = '';
    final title = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Nouvel objectif'),
        content: TextField(autofocus: true, onChanged: (v) => text = v),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Annuler'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, text),
            child: const Text('Ajouter'),
          ),
        ],
      ),
    );
    if (title != null && title.trim().isNotEmpty) {
      await store.addGoal(title.trim());
    }
  }

  String _summary(String goalId) {
    final linked = store.tasks.where((t) => t.goalId == goalId).toList();
    if (linked.isEmpty) return 'Aucune tâche liée pour le moment';
    final done = linked.where((t) => t.done).length;
    return '$done sur ${linked.length} tâche(s) terminée(s)';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mes objectifs')),
      floatingActionButton: FloatingActionButton(
        heroTag: 'addGoal',
        tooltip: 'Ajouter un objectif',
        onPressed: () => _add(context),
        child: const Icon(Icons.add),
      ),
      body: ListenableBuilder(
        listenable: store,
        builder: (context, _) {
          if (store.goals.isEmpty) {
            return const EmptyState(
                icon: Icons.flag, text: 'Définis ton premier objectif.');
          }
          return ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 88),
            children: [
              const PageHeader(
                icon: Icons.emoji_events,
                title: 'Vise haut',
                subtitle: 'Chaque tâche cochée te rapproche du but.',
              ),
              for (final g in store.goals)
                Tile(
                  child: ListTile(
                    leading: const Icon(Icons.flag, color: yellow, size: 32),
                    title: Text(g.title),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 8),
                        LinearProgressIndicator(
                          value: store.progress(g),
                          minHeight: 10,
                          borderRadius: BorderRadius.circular(5),
                        ),
                        const SizedBox(height: 6),
                        Text(_summary(g.id)),
                      ],
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete_outline),
                      tooltip: 'Supprimer',
                      onPressed: () => store.removeGoal(g),
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}
