import 'package:code_forge/code_forge.dart';
import 'package:dash_tools/common/clipboard_recognizer.dart';
import 'package:dash_tools/common/tool_order.dart';
import 'package:dash_tools/tools/registry.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:timezone/data/latest.dart' as tz;

import '../helpers/test_app.dart';
import '../robots/app_robot.dart';

// The bolt button promises "open this in the right tool": the clipboard text
// must arrive there, and in the mode that does something useful with it.
void main() {
  late ToolOrderNotifier notifier;
  late ClipboardRecognizer recognizer;

  setUpAll(() async {
    tz.initializeTimeZones();
    await ensureRustLib();
  });

  setUp(() async {
    await setUpTestEnv();
    notifier = await ToolOrderNotifier.load();
    recognizer = ClipboardRecognizer();
  });

  tearDown(() {
    notifier.dispose();
    recognizer.dispose();
  });

  Future<AppRobot> openFromClipboard(WidgetTester tester, String clipboard, String expectedTool) async {
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (call) async => call.method == 'Clipboard.getData' ? {'text': clipboard} : null,
    );
    addTearDown(
      () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(SystemChannels.platform, null),
    );
    // Start on a tool no clipboard content routes to.
    await notifier.reorder(notifier.tools.indexWhere((t) => t.id == 'case_converter'), 0);
    final app = AppRobot(tester);
    tester.platformDispatcher.textScaleFactorTestValue = 0.5;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await app.pumpNavPane(notifier, recognizer);
    await recognizer.check();
    expect(recognizer.match?.id, expectedTool);
    await tester.pump();
    await tester.tap(find.byIcon(Icons.bolt));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    return app;
  }

  List<String> fieldTexts(WidgetTester tester) =>
      tester.widgetList<EditableText>(find.byType(EditableText)).map((e) => e.controller.text).toList();

  const jwt =
      'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOiIxMjM0NTY3ODkwIiwibmFtZSI6IkpvaG4gRG9lIiwiaWF0IjoxNTE2MjM5MDIyfQ'
      '.SflKxwRJSMeKKF2QT4fwpMeJf36POk6yJV_adQssw5c';

  for (final (tool, clipboard, expected) in [
    ('base64_text', 'aGVsbG8gZnJvbSB0aGUgY2xpcGJvYXJk\n', 'hello from the clipboard'),
    ('url_encoder', 'caf%C3%A9%20%26%20bar', 'café & bar'),
    ('html_entity', '&lt;b&gt;hi&lt;/b&gt;', '<b>hi</b>'),
    ('hex_ascii', '68656c6c6f20776f726c64', 'hello world'),
    ('query_string', 'a=1&b=2', '{\n  "a": "1",\n  "b": "2"\n}'),
    ('cron_expression', '15 3 * * 1', '15 3 * * 1'),
    ('unix_timestamp', '1700000000', '1700000000'),
    ('unix_timestamp', '1700000000123', '1700000000'),
    ('regex_tester', r'/^\d{3}-[a-z]+$/gi', r'^\d{3}-[a-z]+$'),
    ('jwt_debugger', jwt, jwt),
  ]) {
    testWidgets('$tool opens with $clipboard', (tester) async {
      await openFromClipboard(tester, clipboard, tool);
      expect(fieldTexts(tester), contains(expected));
      await tester.pump(const Duration(seconds: 1));
    });
  }

  for (final (tool, clipboard, expected) in [
    ('json_formatter', '{"a":1}', '{\n  "a": 1\n}'),
    ('xml_formatter', '<?xml version="1.0"?><a><b/></a>', '<?xml version="1.0"?><a><b/></a>'),
    ('yaml_formatter', 'name: x\nport: 1', 'name: x\nport: 1'),
    ('docker_run_compose', 'docker run -p 8080:80 nginx', 'docker run -p 8080:80 nginx'),
  ]) {
    codeForgeTest('$tool opens with clipboard text', (tester) async {
      await openFromClipboard(tester, clipboard, tool);
      expect(tester.widgetList<CodeForge>(find.byType(CodeForge)).map((e) => e.controller!.text), contains(expected));
      await tester.pump(const Duration(seconds: 1));
    });
  }

  testWidgets('a pasted JWT is not checked against the sample secret', (tester) async {
    await openFromClipboard(tester, jwt, 'jwt_debugger');
    expect(find.text('Invalid signature'), findsNothing);
    expect(find.text('Valid JWT'), findsOneWidget);
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('clipboard text does not follow the user to the next tool', (tester) async {
    final app = await openFromClipboard(tester, 'a=1&b=2', 'query_string');
    await app.navigateTo('url_encoder');
    expect(fieldTexts(tester), isNot(contains('a=1&b=2')));
  });

  testWidgets('clipboard text stays with its tool when the sidebar is reordered', (tester) async {
    await openFromClipboard(tester, 'a=1&b=2', 'query_string');
    // From the same category: a tool can't be moved into another one.
    final from = notifier.tools.indexWhere((t) => t.id == 'number_base');
    await notifier.reorder(from, notifier.tools.indexWhere((t) => t.id == 'query_string'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    expect(fieldTexts(tester), isNot(contains('a=1&b=2')));
  });

  test('every tool with a detector can receive the text, except generators', () {
    final missing = toolRegistry.where((t) => t.detector != null && t.openWith == null).map((t) => t.id);
    // json_escape shares the JSON detector at lower confidence, so it never wins.
    expect(missing, unorderedEquals(['uuid_generator', 'json_escape']));
  });
}
