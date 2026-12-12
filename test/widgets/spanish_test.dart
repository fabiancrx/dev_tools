import 'dart:convert';
import 'dart:io';

import 'package:dash_tools/common/tool_order.dart';
import 'package:dash_tools/app/reorder_screen.dart';
import 'package:dash_tools/l10n/l10n.dart';
import 'package:dash_tools/tools/registry.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:timezone/data/latest.dart' as tz;

import '../helpers/test_app.dart';

// A string written straight into a widget stays English in every language, and
// comparing the translation files can't find it. So open the screens in Spanish
// and look for English words.

Set<String> _words(String text) =>
    RegExp(r'\p{L}{3,}', unicode: true).allMatches(text).map((m) => m[0]!.toLowerCase()).toSet();

Set<String> _vocabulary(String lang) => {
  for (final MapEntry(:key, :value)
      in (jsonDecode(File('lib/l10n/arb/app_$lang.arb').readAsStringSync()) as Map).entries)
    if (!(key as String).startsWith('@')) ..._words(value as String),
};

/// Words the English texts use and the Spanish ones never do, except those that
/// are also claim names, regex or cron syntax, or editor theme names.
final _english = _vocabulary(
  'en',
).difference(_vocabulary('es')).difference(const {'name', 'email', 'abc', 'midnight', 'one'});

// Content rather than interface: sample input, the output made from it, and
// reference data that is still only in English.
const _skippedTools = {'http_status', 'mime_lookup', 'string_inspector', 'case_converter'};

List<String> _interfaceTexts(WidgetTester tester) => [
  for (final w in tester.widgetList<Text>(find.byType(Text, skipOffstage: false))) ?w.data,
  for (final w in tester.widgetList<Tooltip>(find.byType(Tooltip, skipOffstage: false))) ?w.message,
];

void main() {
  setUpAll(() async {
    await ensureRustLib();
    tz.initializeTimeZones();
  });
  setUp(setUpTestEnv);

  Future<void> open(WidgetTester tester, Widget screen) async {
    setUpView(tester);
    tester.platformDispatcher.localesTestValue = const [Locale('es')];
    addTearDown(tester.platformDispatcher.clearLocalesTestValue);
    tester.platformDispatcher.textScaleFactorTestValue = 0.5;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await tester.pumpWidget(testApp(screen));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
  }

  void expectNoEnglish(WidgetTester tester) {
    expect({
      for (final text in _interfaceTexts(tester))
        if (_words(text).intersection(_english) case final words when words.isNotEmpty) text: words,
    }, isEmpty);
  }

  for (final tool in toolRegistry.where((t) => !_skippedTools.contains(t.id))) {
    final usesEditor = const {
      'json_formatter',
      'xml_formatter',
      'yaml_formatter',
      'json_yaml_converter',
      'docker_run_compose',
    }.contains(tool.id);
    (usesEditor ? codeForgeTest : testWidgets)('${tool.id} has no English text', (tester) async {
      await open(tester, Builder(builder: tool.builder));
      expectNoEnglish(tester);

      // Reference panels are closed at first.
      final info = find.widgetWithIcon(IconButton, Icons.info_outline);
      if (info.evaluate().isNotEmpty) {
        await tester.tap(info.first);
        await tester.pump(const Duration(milliseconds: 300));
        expectNoEnglish(tester);
        for (var i = 0; i < 6; i++) {
          await tester.drag(find.byType(ListView).last, const Offset(0, -500));
          await tester.pump();
          expectNoEnglish(tester);
        }
      }
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 1));
    });
  }

  testWidgets('settings have no English text', (tester) async {
    final order = await ToolOrderNotifier.load();
    await open(tester, ReorderScreen(notifier: order));
    expectNoEnglish(tester);
  });

  // The tray has no widget to take the language from.
  testWidgets('text outside the widget tree follows the system language', (tester) async {
    addTearDown(tester.platformDispatcher.clearLocalesTestValue);
    tester.platformDispatcher.localesTestValue = const [Locale('es', 'UY')];
    expect(systemL10n.trayQuit, 'Salir');
    tester.platformDispatcher.localesTestValue = const [Locale('fr'), Locale('es')];
    expect(systemL10n.trayQuit, 'Salir');
    tester.platformDispatcher.localesTestValue = const [Locale('fr')];
    expect(systemL10n.trayQuit, 'Quit');
  });
}
