import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:inbound_news/main.dart';

void main() {
  testWidgets('App builds without crashing', (WidgetTester tester) async {
    await tester.pumpWidget(const InboundNewsApp());
    expect(find.text('INBOUND'), findsOneWidget);
  });
}
