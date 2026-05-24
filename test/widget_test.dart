import 'package:flutter_test/flutter_test.dart';
import 'package:latihan_flutter/main.dart';

void main() {
  testWidgets('shows login page', (tester) async {
    await tester.pumpWidget(const CafeOrderApp());

    expect(find.text('Daily Brew'), findsOneWidget);
    expect(find.text('Login'), findsOneWidget);
  });
}
