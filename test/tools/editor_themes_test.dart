import 'package:dash_tools/common/editor_themes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_highlight/themes/androidstudio.dart';
import 'package:flutter_highlight/themes/atom-one-light.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('resolveEditorTheme', () {
    test('null id + light returns atomOneLightTheme', () {
      expect(resolveEditorTheme(null, Brightness.light), same(atomOneLightTheme));
    });

    test('null id + dark returns androidstudioTheme', () {
      expect(resolveEditorTheme(null, Brightness.dark), same(androidstudioTheme));
    });

    test('known id returns that theme regardless of brightness', () {
      final light = resolveEditorTheme('dracula', Brightness.light);
      final dark = resolveEditorTheme('dracula', Brightness.dark);
      expect(light, same(dark));
      expect(light, same(kEditorThemes.firstWhere((t) => t.id == 'dracula').data));
    });

    test('unknown id falls back to system defaults', () {
      expect(resolveEditorTheme('does-not-exist', Brightness.light), same(atomOneLightTheme));
      expect(resolveEditorTheme('does-not-exist', Brightness.dark), same(androidstudioTheme));
    });

    test('all kEditorThemes ids resolve to their own data', () {
      for (final theme in kEditorThemes) {
        expect(resolveEditorTheme(theme.id, Brightness.dark), same(theme.data));
      }
    });

    test('monokai-sublime resolves correctly', () {
      final theme = kEditorThemes.firstWhere((t) => t.id == 'monokai-sublime');
      expect(theme.label, 'Monokai Sublime');
      expect(theme.brightness, Brightness.dark);
      expect(resolveEditorTheme('monokai-sublime', Brightness.light), same(theme.data));
    });
  });

  group('EditorThemeOption.brightness', () {
    test('light themes are marked light', () {
      final lightIds = {'a11y-light', 'atom-one-light', 'github', 'solarized-light', 'xcode'};
      for (final t in kEditorThemes) {
        if (lightIds.contains(t.id)) {
          expect(t.brightness, Brightness.light, reason: '${t.id} should be light');
        }
      }
    });

    test('dark themes are marked dark', () {
      final darkIds = {'androidstudio', 'dracula', 'monokai', 'monokai-sublime', 'nord', 'tomorrow-night'};
      for (final t in kEditorThemes) {
        if (darkIds.contains(t.id)) {
          expect(t.brightness, Brightness.dark, reason: '${t.id} should be dark');
        }
      }
    });
  });
}
