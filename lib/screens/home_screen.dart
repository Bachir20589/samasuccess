import 'package:flutter/material.dart';

import '../store.dart';
import 'dashboard_screen.dart';
import 'focus_screen.dart';
import 'goals_screen.dart';
import 'tasks_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, required this.store});

  final Store store;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    // IndexedStack garde le minuteur actif quand on change d'onglet.
    return Scaffold(
      body: IndexedStack(
        index: _index,
        children: [
          DashboardScreen(
            store: widget.store,
            onOpenTab: (i) => setState(() => _index = i),
          ),
          TasksScreen(store: widget.store),
          GoalsScreen(store: widget.store),
          const FocusScreen(),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home), label: 'Accueil'),
          NavigationDestination(icon: Icon(Icons.checklist), label: 'Tâches'),
          NavigationDestination(icon: Icon(Icons.flag), label: 'Objectifs'),
          NavigationDestination(icon: Icon(Icons.timer), label: 'Focus'),
        ],
      ),
    );
  }
}
