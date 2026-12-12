import 'package:code_forge/code_forge.dart';
import 'package:dash_tools/common/tool_input_cache.dart';
import 'package:dash_tools/tools/base64/base64_controller.dart';
import 'package:dash_tools/tools/base64/base64_converter_screen.dart';
import 'package:dash_tools/tools/case_converter/case_converter_screen.dart';
import 'package:dash_tools/tools/cron_expression/cron_expression_screen.dart';
import 'package:dash_tools/tools/docker/docker_run_to_compose_screen.dart';
import 'package:dash_tools/tools/hash_generator/hash_generator_screen.dart';
import 'package:dash_tools/tools/html_entity/html_entity_screen.dart';
import 'package:dash_tools/tools/json/json_escape_screen.dart';
import 'package:dash_tools/tools/json/json_formatter_screen.dart';
import 'package:dash_tools/tools/json_yaml/json_yaml_converter_screen.dart';
import 'package:dash_tools/tools/qr_code/qr_code_screen.dart';
import 'package:dash_tools/tools/query_string/query_string_screen.dart';
import 'package:dash_tools/tools/regex_tester/regex_tester_screen.dart';
import 'package:dash_tools/tools/string_inspector/string_inspector_screen.dart';
import 'package:dash_tools/tools/url_encoder/url_encoder_screen.dart';
import 'package:dash_tools/tools/xml/xml_formatter_screen.dart';
import 'package:dash_tools/tools/yaml/yaml_formatter_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../helpers/test_app.dart';

// Invariant (docs/todo.md issue 1): when a tool opens with an empty cache and
// sampleOnFirstOpen is on, the sample must be *shown* but never *persisted*.
// If the sample is cached, it loads from cache on every subsequent open and the
// toggle becomes dead after the first open. Init-time writes (cache-load OR
// sample-fill) must therefore never write back to cache — only genuine edits do.

Future<Set<String>> _cachedKeys() async =>
    (await SharedPreferences.getInstance()).getKeys().where((k) => k.startsWith('tool_input_')).toSet();

const _textFieldTools = <String, Widget>{
  'base64': Base64ConverterScreen(),
  'case_converter': CaseConverterScreen(),
  'cron_expression': CronExpressionScreen(),
  'hash_generator_input': HashGeneratorScreen(),
  'html_entity': HtmlEntityScreen(),
  'json_escape': JsonConverterScreen(),
  'qr_code': QrCodeScreen(),
  'query_string': QueryStringScreen(),
  'regex_pattern': RegexTesterScreen(),
  'string_inspector': StringInspectorScreen(),
  'url_encoder': UrlEncoderScreen(),
};

const _codeForgeTools = <String, Widget>{
  'docker_run_compose': DockerRunToComposeScreen(),
  'json_yaml_converter': JsonYamlConverterScreen(),
  'xml_formatter': XmlFormatterScreen(),
  'yaml_formatter': YamlFormatterScreen(),
};

// The test font is far wider than real ones and overflows some layouts, so
// shrink text: these tests are about caching, not layout.
void _setUpSmallTextView(WidgetTester tester) {
  setUpView(tester);
  tester.platformDispatcher.textScaleFactorTestValue = 0.5;
  addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
}

void main() {
  setUpAll(() async => ensureRustLib());
  setUp(setUpTestEnv);

  testWidgets('TextField tool: sample shown but not cached (base64)', (tester) async {
    setUpView(tester);
    await tester.pumpWidget(testApp(const Base64ConverterScreen()));
    await tester.pump(); // let ToolInputCache.load().then() fire
    await tester.pump();

    // Sample is shown in the input field.
    expect(find.text(Base64Controller.sample), findsOneWidget);
    // But it must NOT have been written back to the cache.
    expect(await ToolInputCache.load('base64'), isNull);
  });

  codeForgeTest('CodeForge tool: sample shown but not cached (json_formatter)', (tester) async {
    setUpView(tester);
    await tester.pumpWidget(testApp(const JsonFormatterScreen()));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    // The editor is populated with the sample (non-empty), but the sample must
    // NOT have been persisted — this is the load-bearing case: it only holds if
    // CodeForgeController notifies its listener synchronously on text assignment.
    expect(await ToolInputCache.load('json_formatter'), isNull);
  });

  // Format's output is the user's own document, not app-supplied text.
  codeForgeTest('json_formatter: formatting user input keeps it cached', (tester) async {
    setUpView(tester);
    await tester.pumpWidget(testApp(const JsonFormatterScreen()));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    tester.widget<CodeForge>(find.byType(CodeForge)).controller!.text = '{"a":1}';
    await tester.tap(find.byType(ElevatedButton));
    await tester.pump(const Duration(milliseconds: 300));
    expect(await ToolInputCache.load('json_formatter'), '{\n  "a": 1\n}');
  });

  for (final MapEntry(key: id, value: screen) in _textFieldTools.entries) {
    // Focusing a field moves the selection, which notifies the same listener an
    // edit does. Looking at the sample must not count as editing it.
    testWidgets('$id: focusing the sample does not cache it, editing does', (tester) async {
      _setUpSmallTextView(tester);
      await tester.pumpWidget(testApp(screen));
      await tester.pump();
      await tester.pump();

      final fields = find.byType(EditableText);
      for (var i = 0; i < fields.evaluate().length; i++) {
        final controller = tester.widget<EditableText>(fields.at(i)).controller;
        controller.selection = const TextSelection.collapsed(offset: 0);
      }
      await tester.pump();
      expect(await _cachedKeys(), isEmpty);

      // The sample-filled field; skips empty ones such as the HMAC key.
      final input = fields
          .evaluate()
          .map((e) => e.widget as EditableText)
          .firstWhere((w) => !w.readOnly && w.controller.text.isNotEmpty)
          .controller;
      final sample = input.text;
      expect(sample, isNotEmpty);

      input.text = '1';
      await tester.pump();
      expect(await ToolInputCache.load(id), '1');

      // Typing the sample back is an edit too: the cache must follow it.
      input.text = sample;
      await tester.pump();
      expect(await ToolInputCache.load(id), sample);
      await tester.pump(const Duration(seconds: 1));
    });
  }

  for (final MapEntry(key: id, value: screen) in _codeForgeTools.entries) {
    codeForgeTest('$id: sample shown but not cached', (tester) async {
      _setUpSmallTextView(tester);
      await tester.pumpWidget(testApp(screen));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      expect(await _cachedKeys(), isEmpty);
    });
  }
}
