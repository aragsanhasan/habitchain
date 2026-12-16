import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:habitchain/app.dart';
import 'package:habitchain/config.dart';
import 'package:habitchain/data/local_store.dart';
import 'package:habitchain/data/repository.dart';
import 'package:habitchain/state/app_state.dart';

void main() {
  testWidgets('app loads and shows the dashboard and list', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final state = AppState(Repository(LocalStore()));
    await state.load();
    await tester.pumpWidget(App(state: state));
    expect(find.text(appName), findsOneWidget);
    expect(find.text('Insights'), findsOneWidget);
    await tester.tap(find.text(plural));
    await tester.pumpAndSettle();
    expect(find.text('Search'), findsOneWidget);
  });
}
