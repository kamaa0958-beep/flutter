// Copyright 2024 Smart Expense Tracker. All rights reserved.

import 'package:flutter_test/flutter_test.dart';
import 'package:platform_view/main.dart';

void main() {
  testWidgets('App loads dashboard screen', (WidgetTester tester) async {
    await tester.pumpWidget(const SmartExpenseTrackerApp());
    expect(find.text('متتبع المصروفات الذكي'), findsWidgets);
  });
}
