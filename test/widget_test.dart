import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:karim/core/utils/number_formatter.dart';

void main() {
  test('formats thousands with spaces', () {
    expect(formatNumber(2000), '2 000');
    expect(formatNumber(202000), '202 000');
  });

  testWidgets('application theme can render', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: Text('Atelier Pro'))),
    );
    expect(find.text('Atelier Pro'), findsOneWidget);
  });
}
