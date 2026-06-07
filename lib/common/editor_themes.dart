import 'package:flutter/material.dart';
import 'package:flutter_highlight/themes/a11y-dark.dart';
import 'package:flutter_highlight/themes/a11y-light.dart';
import 'package:flutter_highlight/themes/androidstudio.dart';
import 'package:flutter_highlight/themes/atom-one-dark.dart';
import 'package:flutter_highlight/themes/atom-one-light.dart';
import 'package:flutter_highlight/themes/dracula.dart';
import 'package:flutter_highlight/themes/github.dart';
import 'package:flutter_highlight/themes/monokai-sublime.dart';
import 'package:flutter_highlight/themes/monokai.dart';
import 'package:flutter_highlight/themes/night-owl.dart';
import 'package:flutter_highlight/themes/nord.dart';
import 'package:flutter_highlight/themes/solarized-dark.dart';
import 'package:flutter_highlight/themes/solarized-light.dart';
import 'package:flutter_highlight/themes/tomorrow-night.dart';
import 'package:flutter_highlight/themes/vs2015.dart';
import 'package:flutter_highlight/themes/xcode.dart';

class EditorThemeOption {
  final String id;
  final String label;
  final Brightness brightness;
  final Map<String, TextStyle> data;

  const EditorThemeOption({
    required this.id,
    required this.label,
    required this.brightness,
    required this.data,
  });
}

const kEditorThemes = <EditorThemeOption>[
  EditorThemeOption(
    id: 'a11y-dark',
    label: 'A11y Dark',
    brightness: .dark,
    data: a11yDarkTheme,
  ),
  EditorThemeOption(
    id: 'a11y-light',
    label: 'A11y Light',
    brightness: .light,
    data: a11yLightTheme,
  ),
  EditorThemeOption(
    id: 'androidstudio',
    label: 'Android Studio',
    brightness: .dark,
    data: androidstudioTheme,
  ),
  EditorThemeOption(
    id: 'atom-one-dark',
    label: 'Atom One Dark',
    brightness: .dark,
    data: atomOneDarkTheme,
  ),
  EditorThemeOption(
    id: 'atom-one-light',
    label: 'Atom One Light',
    brightness: .light,
    data: atomOneLightTheme,
  ),
  EditorThemeOption(
    id: 'dracula',
    label: 'Dracula',
    brightness: .dark,
    data: draculaTheme,
  ),
  EditorThemeOption(
    id: 'github',
    label: 'GitHub',
    brightness: .light,
    data: githubTheme,
  ),
  EditorThemeOption(
    id: 'monokai',
    label: 'Monokai',
    brightness: .dark,
    data: monokaiTheme,
  ),
  EditorThemeOption(
    id: 'monokai-sublime',
    label: 'Monokai Sublime',
    brightness: .dark,
    data: monokaiSublimeTheme,
  ),
  EditorThemeOption(
    id: 'night-owl',
    label: 'Night Owl',
    brightness: .dark,
    data: nightOwlTheme,
  ),
  EditorThemeOption(
    id: 'nord',
    label: 'Nord',
    brightness: .dark,
    data: nordTheme,
  ),
  EditorThemeOption(
    id: 'solarized-dark',
    label: 'Solarized Dark',
    brightness: .dark,
    data: solarizedDarkTheme,
  ),
  EditorThemeOption(
    id: 'solarized-light',
    label: 'Solarized Light',
    brightness: .light,
    data: solarizedLightTheme,
  ),
  EditorThemeOption(
    id: 'tomorrow-night',
    label: 'Tomorrow Night',
    brightness: .dark,
    data: tomorrowNightTheme,
  ),
  EditorThemeOption(
    id: 'vs2015',
    label: 'VS2015',
    brightness: .dark,
    data: vs2015Theme,
  ),
  EditorThemeOption(
    id: 'xcode',
    label: 'Xcode',
    brightness: .light,
    data: xcodeTheme,
  ),
];

Map<String, TextStyle> resolveEditorTheme(String? id, Brightness brightness) {
  if (id == null) {
    return brightness == Brightness.light
        ? atomOneLightTheme
        : androidstudioTheme;
  }

  for (final t in kEditorThemes) {
    if (t.id == id) return t.data;
  }
  return brightness == Brightness.light
      ? atomOneLightTheme
      : androidstudioTheme;
}
