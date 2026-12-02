import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:freezed_example/main.dart' as app;

void main() {
  testWidgets('The app displays the serialized sample user on startup', (
    tester,
  ) async {
    app.main();
    await tester.pumpAndSettle();

    expect(find.text('Freezed Example'), findsOneWidget);
    final json = tester.widget<SelectableText>(find.byType(SelectableText));
    expect(jsonDecode(json.data!), {
      'name': 'User A',
      'age': 30,
      'locations': [
        {'city': 'Helena', 'zipcode': '59601'},
      ],
    });
  });
}
