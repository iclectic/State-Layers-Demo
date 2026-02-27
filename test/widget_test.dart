import 'package:flutter_test/flutter_test.dart';
import 'package:state_layers_demo/main.dart';

void main() {
  testWidgets('App launches smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const DemoShopApp());
    await tester.pumpAndSettle();

    // I verify the home screen renders with the app title.
    expect(find.text('Demo Shop'), findsOneWidget);
  });
}
