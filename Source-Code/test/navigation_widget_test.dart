import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:refundia/app.dart';
import 'package:refundia/providers/app_state.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('Full navigation flow across all 8 Refundia features', (tester) async {
    final appState = AppState();
    await appState.load();

    await tester.pumpWidget(RefundiaApp(appState: appState));
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();

    // Register a new user
    await tester.tap(find.text('New to Refundia? Create an account'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField).at(0), 'Diksha');
    await tester.enterText(find.byType(TextFormField).at(1), 'diksha@example.com');
    await tester.enterText(find.byType(TextFormField).at(2), 'secret123');
    await tester.tap(find.text('Register'));
    await tester.pumpAndSettle();

    // Dashboard visible
    expect(find.text('Welcome, Diksha'), findsOneWidget);

    // Navigate to Learn, Search, Quiz, Progress tabs
    await tester.tap(find.text('Learn'));
    await tester.pumpAndSettle();
    expect(find.text('Online Shopping Return Windows'), findsOneWidget);

    await tester.tap(find.text('Search'));
    await tester.pumpAndSettle();
    expect(find.byType(TextField), findsOneWidget);

    await tester.tap(find.text('Quiz'));
    await tester.pumpAndSettle();
    expect(find.text('Question 1 of 5'), findsOneWidget);

    await tester.tap(find.text('Progress'));
    await tester.pumpAndSettle();
    expect(find.text('Topic Checklist'), findsOneWidget);

    // Navigate to Bookmarks and Profile from AppBar
    await tester.tap(find.byTooltip('Bookmarks'));
    await tester.pumpAndSettle();
    expect(find.text('Bookmarks'), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Profile & Settings'));
    await tester.pumpAndSettle();
    expect(find.text('Profile & Settings'), findsOneWidget);
  });
}
