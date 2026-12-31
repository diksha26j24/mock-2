import 'package:flutter_test/flutter_test.dart';
import 'package:refundia/app.dart';
import 'package:refundia/providers/app_state.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('RefundiaApp boots to SplashScreen and AuthScreen when logged out', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final appState = AppState();
    await appState.load();

    await tester.pumpWidget(RefundiaApp(appState: appState));
    expect(find.text('Refundia'), findsOneWidget);

    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();
    expect(find.text('Welcome to Refundia'), findsOneWidget);
  });
}
