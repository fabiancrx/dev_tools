import 'dart:convert';
import 'dart:io';

import 'package:dash_tools/l10n/l10n.dart';
import 'package:dash_tools/tools/registry.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

// A missing translation silently falls back to English, so nothing else fails.
void main() {
  Set<String> keys(String lang) => (jsonDecode(File('lib/l10n/arb/app_$lang.arb').readAsStringSync()) as Map)
      .keys
      .cast<String>()
      .where((k) => !k.startsWith('@'))
      .toSet();

  test('every English string has a Spanish translation', () {
    expect(keys('en').difference(keys('es')), isEmpty);
  });

  test('every tool has a name and description in each language', () {
    for (final locale in AppLocalizations.supportedLocales) {
      final l10n = lookupAppLocalizations(Locale(locale.languageCode));
      for (final tool in toolRegistry) {
        expect(l10n.toolName(tool.id), isNot(tool.id), reason: '$locale');
        expect(l10n.toolDescription(tool.id), isNot(tool.id), reason: '$locale');
      }
    }
  });
}
