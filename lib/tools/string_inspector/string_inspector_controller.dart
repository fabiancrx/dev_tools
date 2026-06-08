import 'package:dash_tools/common/app_settings.dart';
import 'package:flutter/foundation.dart';

import 'string_inspector.dart';

class StringInspectorController extends ChangeNotifier {
  static const sample =
      'The quick brown fox jumps over the lazy dog.\n'
      'Pack my box with five dozen liquor jugs.\n'
      'How vexingly quick daft zebras jump!';

  String _input = '';
  StringStats _stats = StringStats.empty;

  String get input => _input;
  StringStats get stats => _stats;

  void setInput(String value) {
    _input = value;
    if (AppSettings.instance.autoRun) _update();
  }

  void run() => _update();

  void _update() {
    _stats = inspectString(_input);
    notifyListeners();
  }
}
