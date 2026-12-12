import 'package:code_forge/code_forge.dart';
import 'package:dash_tools/common/tool_input_cache.dart';
import 'package:dash_tools/tools/json/json_formatter_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/test_app.dart';

// A JSONPath result replaces the document in the same editor that is saved
// between sessions. The saved text must stay the user's document, or closing
// the app with a query active loses it.

const _document = '{"a":{"b":1},"c":2}';

CodeForgeController _editor(WidgetTester tester) => tester.widget<CodeForge>(find.byType(CodeForge)).controller!;

// The screen's query field, as opposed to any field inside the editor.
final _queryField = find.byWidgetPredicate((w) => w is TextField && w.decoration?.prefixIcon != null);

Future<void> _query(WidgetTester tester, String expression) async {
  await tester.enterText(_queryField, expression);
  await tester.pump(const Duration(milliseconds: 300));
}

Future<String?> _saved() => ToolInputCache.load('json_formatter');

Future<void> _openWithDocument(WidgetTester tester) async {
  setUpView(tester);
  await tester.pumpWidget(testApp(const JsonFormatterScreen()));
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 300));
  _editor(tester).text = _document;
  await tester.pump();
  expect(await _saved(), _document);
}

void main() {
  setUpAll(() async => ensureRustLib());
  setUp(setUpTestEnv);

  codeForgeTest('the document stays saved while a query result is shown', (tester) async {
    await _openWithDocument(tester);

    await _query(tester, r'$.c');
    expect(_editor(tester).text, '2');
    expect(await _saved(), _document);

    await _query(tester, '');
    expect(_editor(tester).text, _document);
    expect(await _saved(), _document);
  });

  codeForgeTest('edits are saved and kept when the query is invalid', (tester) async {
    await _openWithDocument(tester);

    // No result is shown, so the editor still holds the document.
    await _query(tester, r'$[');
    expect(_editor(tester).text, _document);
    _editor(tester).text = '{"a":3}';
    await tester.pump();
    expect(await _saved(), '{"a":3}');

    await _query(tester, r'$.a');
    expect(_editor(tester).text, '3');
    await _query(tester, '');
    expect(_editor(tester).text, '{"a":3}');
  });

  codeForgeTest('replacing the document ends the query and saves the new one', (tester) async {
    await _openWithDocument(tester);
    await _query(tester, r'$.c');

    await tester.tap(find.text('Sample'));
    await tester.pump(const Duration(milliseconds: 300));

    expect(tester.widget<TextField>(_queryField).controller!.text, isEmpty);
    expect(_editor(tester).text, contains('Konfabulator'));
    expect(await _saved(), _editor(tester).text);
  });
}
