import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:belen_mobprog/main.dart';

void main() {
  testWidgets('App opens on the Home screen', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.byType(MaterialApp), findsOneWidget);
    expect(find.text('Bookface'), findsOneWidget);
    expect(find.byIcon(Icons.home), findsOneWidget);
  });
}
