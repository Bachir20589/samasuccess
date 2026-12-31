import 'package:flutter/material.dart';

import '../store.dart';

class TasksScreen extends StatelessWidget {
  const TasksScreen({super.key, required this.store});

  final Store store;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mes tâches')),
      floatingActionButton: FloatingActionButton(
        heroTag: 'addTask',
        tooltip: 'Ajouter une tâche',
        onPressed: () => showModalBottomSheet<void>(
          context: context,
          isScrollControlled: true,
          builder: (_) => _TaskForm(store: store),
        ),
        child: const Icon(Icons.add),
      ),
      body: ListenableBuilder(
        listenable: store,
        builder: (context, _) {
          if (store.tasks.isEmpty) {
            return const Center(child: Text('Ajoute ta première tâche.'));
          }
          return ListView(
            children: [
              for (final t in store.tasks)
                Dismissible(
                  key: ValueKey(t.id),
                  onDismissed: (_) => store.removeTask(t),
                  background: Container(
                      color: Theme.of(context).colorScheme.errorContainer),
                  child: CheckboxListTile(
                    value: t.done,
                    onChanged: (_) => store.toggle(t),
                    title: Text(t.title),
                    subtitle: Text('${t.minutes} min'),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

class _TaskForm extends StatefulWidget {
  const _TaskForm({required this.store});

  final Store store;

  @override
  State<_TaskForm> createState() => _TaskFormState();
}

class _TaskFormState extends State<_TaskForm> {
  final _title = TextEditingController();
  int _minutes = 25;
  String? _goalId;

  @override
  void dispose() {
    _title.dispose();
    super.dispose();
  }

  void _submit() {
    final title = _title.text.trim();
    if (title.isEmpty) return;
    widget.store.addTask(title, _minutes, _goalId);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(
          16, 16, 16, MediaQuery.of(context).viewInsets.bottom + 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextField(
            controller: _title,
            autofocus: true,
            decoration: const InputDecoration(labelText: 'Tâche'),
            onSubmitted: (_) => _submit(),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            children: [
              for (final m in [15, 25, 45, 60])
                ChoiceChip(
                  label: Text('$m min'),
                  selected: _minutes == m,
                  onSelected: (_) => setState(() => _minutes = m),
                ),
            ],
          ),
          Wrap(
            spacing: 8,
            children: [
              for (final g in widget.store.goals)
                ChoiceChip(
                  label: Text(g.title),
                  selected: _goalId == g.id,
                  onSelected: (on) =>
                      setState(() => _goalId = on ? g.id : null),
                ),
            ],
          ),
          const SizedBox(height: 12),
          FilledButton(onPressed: _submit, child: const Text('Ajouter')),
        ],
      ),
    );
  }
}
