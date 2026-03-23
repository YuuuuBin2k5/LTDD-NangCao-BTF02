import 'package:flutter_test/flutter_test.dart';
import 'package:manager_app/main.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const ManagerApp());
    expect(find.text('GIỚI THIỆU NHÓM'), findsOneWidget);
  });
}
