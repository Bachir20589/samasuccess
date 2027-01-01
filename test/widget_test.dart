import 'package:flutter_test/flutter_test.dart';
import 'package:samasuccess/main.dart';
import 'package:samasuccess/store.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('la progression suit les tâches terminées et reste enregistrée',
      () async {
    final store = await Store.load();
    await store.addGoal('Réussir');
    final goal = store.goals.single;
    await store.addTask('Réviser', 25, goal.id);
    await store.addTask('Exercices', 45, goal.id);
    await store.toggle(store.tasks.first);
    expect(store.progress(goal), 0.5);

    final reloaded = await Store.load();
    expect(reloaded.tasks.length, 2);
  });

  testWidgets("l'application démarre", (tester) async {
    await tester.pumpWidget(SamaSuccessApp(store: await Store.load()));
    // Écran de chargement, puis accueil.
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Démarrer une session'));
    await tester.pumpAndSettle();
    expect(find.text('Concentration'), findsOneWidget);
  });
}
