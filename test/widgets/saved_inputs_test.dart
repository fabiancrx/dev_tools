import 'package:dash_tools/app/reorder_screen.dart';
import 'package:dash_tools/common/tool_input_cache.dart';
import 'package:dash_tools/common/tool_order.dart';
import 'package:dash_tools/tools/base64/base64_converter_screen.dart';
import 'package:dash_tools/tools/hash_generator/hash_generator_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../helpers/test_app.dart';

// Saved inputs are plain text on disk. Secrets must not be written there, and
// the user must be able to erase what is.

Future<void> _openSettings(WidgetTester tester) async {
  setUpView(tester);
  final notifier = await ToolOrderNotifier.load();
  await tester.pumpWidget(testApp(ReorderScreen(notifier: notifier)));
  await tester.pumpAndSettle();
  await tester.scrollUntilVisible(find.text('Clear saved inputs'), 100, scrollable: find.byType(Scrollable).first);
  await tester.tap(find.text('Clear saved inputs'));
  await tester.pumpAndSettle();
}

void main() {
  setUp(setUpTestEnv);

  testWidgets('the HMAC key is never written to disk', (tester) async {
    setUpView(tester);
    await tester.pumpWidget(testApp(const HashGeneratorScreen()));
    await tester.pump();
    await tester.enterText(find.widgetWithText(TextField, 'HMAC key (optional)'), 'top-secret');
    await tester.pump(const Duration(seconds: 1));

    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getKeys().map(prefs.get), isNot(contains('top-secret')));
  });

  test('an HMAC key saved by an older version is deleted, other inputs are kept', () async {
    await ToolInputCache.save('hash_generator_hmac', 'top-secret');
    await ToolInputCache.save('hash_generator_input', 'hello');

    await ToolInputCache.deleteSavedSecrets();

    expect(await ToolInputCache.load('hash_generator_hmac'), isNull);
    expect(await ToolInputCache.load('hash_generator_input'), 'hello');
  });

  testWidgets('clearing saved inputs erases them all but keeps settings', (tester) async {
    SharedPreferences.setMockInitialValues({
      'tool_input_base64': 'a',
      'tool_input_json_formatter': 'b',
      'auto_run': false,
    });
    await _openSettings(tester);
    await tester.tap(find.widgetWithText(FilledButton, 'Clear'));
    await tester.pumpAndSettle();

    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getKeys().where((k) => k.startsWith('tool_input_')), isEmpty);
    expect(prefs.getBool('auto_run'), isFalse);
  });

  testWidgets('cancelling keeps the saved inputs', (tester) async {
    await ToolInputCache.save('base64', 'a');
    await _openSettings(tester);
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(await ToolInputCache.load('base64'), 'a');
  });

  // Settings opens on top of the current tool, which regains focus afterwards.
  testWidgets('a tool left open does not save its input again when refocused', (tester) async {
    setUpView(tester);
    await tester.pumpWidget(testApp(const Base64ConverterScreen()));
    await tester.pump();
    await tester.pump();
    final controller = tester
        .widgetList<EditableText>(find.byType(EditableText))
        .firstWhere((w) => !w.readOnly)
        .controller;
    controller.text = 'secret';
    await tester.pump();
    expect(await ToolInputCache.load('base64'), 'secret');

    await ToolInputCache.clearAll();
    controller.selection = const TextSelection.collapsed(offset: 0);
    await tester.pump();
    expect(await ToolInputCache.load('base64'), isNull);
    await tester.pump(const Duration(seconds: 1));
  });
}
