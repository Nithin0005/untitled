import 'package:flutter_test/flutter_test.dart';
import 'package:untitled/main.dart';

void main() {
  testWidgets('App renders without crashing', (WidgetTester tester) async {
    await tester.pumpWidget(const App());
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.byType(App), findsOneWidget);
  });
}
