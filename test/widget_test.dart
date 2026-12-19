import 'package:flutter_test/flutter_test.dart';
import 'package:bizcard_cloud/main.dart';

void main() {
  testWidgets('Name is required', (tester) async {
    await tester.pumpWidget(const BizCardApp());

    await tester.tap(find.text('צור כרטיס'));
    await tester.pumpAndSettle();

    expect(
      find.text('חובה למלא שם'),
      findsOneWidget,
    );
  });
}