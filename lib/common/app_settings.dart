import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _kAutoRun = 'auto_run';
const _kCompactMode = 'compact_mode';
const _kAccentVariant = 'accent_variant';
const _kCodeEditorTheme = 'code_editor_theme';
const _kOutputWrap = 'output_wrap';
const _kSampleOnFirstOpen = 'sample_on_first_open';

class AppSettings extends ChangeNotifier {
  AppSettings._();
  static final instance = AppSettings._();

  bool _autoRun = true;
  bool get autoRun => _autoRun;

  bool _compactMode = false;
  bool get compactMode => _compactMode;

  /// The name of the selected [YaruVariant], or null to follow the OS accent.
  String? _accentVariant;
  String? get accentVariant => _accentVariant;

  /// The id of the selected editor theme from [kEditorThemes], or null to follow system brightness.
  String? _codeEditorTheme;
  String? get codeEditorTheme => _codeEditorTheme;

  bool _outputWrap = true;
  bool get outputWrap => _outputWrap;

  bool _sampleOnFirstOpen = true;
  bool get sampleOnFirstOpen => _sampleOnFirstOpen;

  static Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    instance._autoRun = prefs.getBool(_kAutoRun) ?? true;
    instance._compactMode = prefs.getBool(_kCompactMode) ?? false;
    instance._accentVariant = prefs.getString(_kAccentVariant);
    instance._codeEditorTheme = prefs.getString(_kCodeEditorTheme);
    instance._outputWrap = prefs.getBool(_kOutputWrap) ?? true;
    instance._sampleOnFirstOpen = prefs.getBool(_kSampleOnFirstOpen) ?? true;
  }

  Future<void> setAutoRun(bool value) async {
    if (_autoRun == value) return;
    _autoRun = value;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_kAutoRun, value);
  }

  Future<void> setCompactMode(bool value) async {
    if (_compactMode == value) return;
    _compactMode = value;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_kCompactMode, value);
  }

  Future<void> setAccentVariant(String? value) async {
    if (_accentVariant == value) return;
    _accentVariant = value;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    if (value == null) {
      await prefs.remove(_kAccentVariant);
    } else {
      await prefs.setString(_kAccentVariant, value);
    }
  }

  Future<void> setOutputWrap(bool value) async {
    if (_outputWrap == value) return;
    _outputWrap = value;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_kOutputWrap, value);
  }

  Future<void> setSampleOnFirstOpen(bool value) async {
    if (_sampleOnFirstOpen == value) return;
    _sampleOnFirstOpen = value;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_kSampleOnFirstOpen, value);
  }

  Future<void> setCodeEditorTheme(String? value) async {
    if (_codeEditorTheme == value) return;
    _codeEditorTheme = value;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    if (value == null) {
      await prefs.remove(_kCodeEditorTheme);
    } else {
      await prefs.setString(_kCodeEditorTheme, value);
    }
  }
}
