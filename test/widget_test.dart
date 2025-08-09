// This is a basic Flutter widget test for WeChat Clone app.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:wechat_clone/main.dart';

void main() {
  testWidgets('WeChat Clone app smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const WeChatCloneApp());

    // Verify that the app loads successfully
    await tester.pumpAndSettle();

    // Verify that we can find the bottom navigation bar
    expect(find.byType(BottomNavigationBar), findsOneWidget);

    // Verify that we can find the main navigation items (using findsAtLeastNWidgets to handle duplicates)
    expect(find.text('微信'), findsAtLeastNWidgets(1));
    expect(find.text('通讯录'), findsAtLeastNWidgets(1));
    expect(find.text('发现'), findsAtLeastNWidgets(1));
    expect(find.text('我'), findsAtLeastNWidgets(1));
  });
}
