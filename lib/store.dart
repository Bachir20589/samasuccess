import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'models.dart';

/// Données locales. En phase 2, Supabase remplacera ce stockage.
class Store extends ChangeNotifier {
  Store._(this._prefs);

  final SharedPreferences _prefs;
  final List<Goal> goals = [];
  final List<Task> tasks = [];

  static Future<Store> load() async {
    final s = Store._(await SharedPreferences.getInstance());
    for (final e in jsonDecode(s._prefs.getString('goals') ?? '[]') as List) {
      s.goals.add(Goal.fromJson(e as Map<String, dynamic>));
    }
    for (final e in jsonDecode(s._prefs.getString('tasks') ?? '[]') as List) {
      s.tasks.add(Task.fromJson(e as Map<String, dynamic>));
    }
    return s;
  }

  String _newId() => DateTime.now().microsecondsSinceEpoch.toString();

  Future<void> _save() async {
    notifyListeners();
    await _prefs.setString(
        'goals', jsonEncode([for (final g in goals) g.toJson()]));
    await _prefs.setString(
        'tasks', jsonEncode([for (final t in tasks) t.toJson()]));
  }

  Future<void> addGoal(String title) {
    goals.add(Goal(id: _newId(), title: title));
    return _save();
  }

  Future<void> removeGoal(Goal goal) {
    goals.remove(goal);
    for (final t in tasks) {
      if (t.goalId == goal.id) t.goalId = null;
    }
    return _save();
  }

  Future<void> addTask(String title, int minutes, String? goalId) {
    tasks.add(
        Task(id: _newId(), title: title, minutes: minutes, goalId: goalId));
    return _save();
  }

  Future<void> toggle(Task task) {
    task.done = !task.done;
    return _save();
  }

  Future<void> removeTask(Task task) {
    tasks.remove(task);
    return _save();
  }

  /// Avancement d'un objectif, entre 0 et 1.
  double progress(Goal goal) {
    final linked = tasks.where((t) => t.goalId == goal.id).toList();
    if (linked.isEmpty) return 0;
    return linked.where((t) => t.done).length / linked.length;
  }
}
