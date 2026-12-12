import 'package:dash_tools/app/reorder_screen.dart';
import 'package:dash_tools/common/tool_order.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/test_app.dart';
import '../robots/settings_robot.dart';

Future<void> _pumpSettings(WidgetTester tester) async {
  final notifier = await ToolOrderNotifier.load();
  await tester.pumpWidget(testApp(ReorderScreen(notifier: notifier)));
  await tester.pumpAndSettle();
}

void main() {
  setUp(setUpTestEnv);

  group('Settings — initial state', () {
    testWidgets('autoRun is on by default', (tester) async {
      setUpView(tester);
      await _pumpSettings(tester);
      await SettingsRobot(tester).verifyAutoRun(true);
    });

    testWidgets('compact mode is off by default', (tester) async {
      setUpView(tester);
      await _pumpSettings(tester);
      await SettingsRobot(tester).verifyCompactMode(false);
    });
  });

  group('Settings — toggles', () {
    testWidgets('turning off Process as you type disables autoRun', (tester) async {
      setUpView(tester);
      await _pumpSettings(tester);

      final robot = SettingsRobot(tester);
      await robot.verifyAutoRun(true);
      await robot.tapAutoRunToggle();
      await robot.verifyAutoRun(false);
    });

    testWidgets('turning on Compact mode enables compactMode', (tester) async {
      setUpView(tester);
      await _pumpSettings(tester);

      final robot = SettingsRobot(tester);
      await robot.verifyCompactMode(false);
      await robot.tapCompactModeToggle();
      await robot.verifyCompactMode(true);
    });
  });

  group('Settings — tools dialog', () {
    testWidgets('dragging a tool reorders it within its category', (tester) async {
      setUpView(tester);
      final notifier = await ToolOrderNotifier.load();
      await tester.pumpWidget(testApp(ReorderScreen(notifier: notifier)));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Customize tools'));
      await tester.pumpAndSettle();
      expect(find.text('ENCODERS'), findsOneWidget);

      // The first tool, which also carries its category's header.
      final gesture = await tester.startGesture(tester.getCenter(find.byIcon(Icons.drag_handle).first));
      await tester.pump(const Duration(milliseconds: 100));
      for (var i = 0; i < 6; i++) {
        await gesture.moveBy(const Offset(0, 20));
        await tester.pump(const Duration(milliseconds: 50));
      }
      await gesture.up();
      await tester.pumpAndSettle();

      final order = notifier.tools.map((t) => t.id).toList();
      expect(order.first, isNot('base64_text'));
      expect(order.indexOf('base64_text'), inInclusiveRange(1, 3));
      expect(find.text('ENCODERS'), findsOneWidget);
    });
  });

  group('Settings — license page', () {
    testWidgets('tapping Licenses opens the license page', (tester) async {
      setUpView(tester);
      await _pumpSettings(tester);

      final robot = SettingsRobot(tester);
      await robot.tapLicenses();
      await robot.verifyLicensePageVisible();
    });
  });
}
