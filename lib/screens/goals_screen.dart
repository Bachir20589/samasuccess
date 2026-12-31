import 'package:flutter/material.dart';

import '../store.dart';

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
            return const Center(child: Text('Définis ton premier objectif.'));
          }
          return ListView(
            children: [
              for (final g in store.goals)
                ListTile(
                  title: Text(g.title),
                  subtitle: LinearProgressIndicator(value: store.progress(g)),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete_outline),
                    tooltip: 'Supprimer',
                    onPressed: () => store.removeGoal(g),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}
