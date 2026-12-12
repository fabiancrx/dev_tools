import 'package:dash_tools/tools/regex_tester/regex_tester.dart';
import 'package:flutter/foundation.dart';

class RegexTesterController extends ChangeNotifier {
  static const samplePattern = r'[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}';
  static const sampleInput =
      'Reach us at support@example.com or billing@company.org\n'
      'Not valid: user@, @domain.com, plain-address';

  String _pattern = '';
  String _input = '';
  RegexResult _result = RegexResult.empty;
  void Function()? _stopRun;
  bool _caseSensitive = true;
  bool _multiLine = false;
  bool _dotAll = false;
  bool _unicode = false;

  String get pattern => _pattern;
  String get input => _input;

  /// The latest finished result; the previous one while a new run is going.
  RegexResult get result => _result;
  bool get caseSensitive => _caseSensitive;
  bool get multiLine => _multiLine;
  bool get dotAll => _dotAll;
  bool get unicode => _unicode;

  void setPattern(String v) {
    _pattern = v;
    _update();
  }

  /// Loads a `/pattern/flags` literal. Flags Dart has no equivalent for, like
  /// `g`, are ignored. Anything else is taken as a bare pattern.
  void openLiteral(String literal) {
    final match = RegExp(r'^/(.+)/([a-z]*)$').firstMatch(literal);
    final flags = match?[2] ?? '';
    _pattern = match?[1] ?? literal;
    _caseSensitive = !flags.contains('i');
    _multiLine = flags.contains('m');
    _dotAll = flags.contains('s');
    _unicode = flags.contains('u');
    _update();
  }

  void setInput(String v) {
    _input = v;
    _update();
  }

  void setCaseSensitive(bool v) {
    _caseSensitive = v;
    _update();
  }

  void setMultiLine(bool v) {
    _multiLine = v;
    _update();
  }

  void setDotAll(bool v) {
    _dotAll = v;
    _update();
  }

  void setUnicode(bool v) {
    _unicode = v;
    _update();
  }

  void _update() {
    _stopRun?.call();
    _stopRun = null;
    if (_pattern.isEmpty) {
      _result = RegexResult.empty;
    } else {
      _stopRun = runRegexInBackground(
        _pattern,
        _input,
        caseSensitive: _caseSensitive,
        multiLine: _multiLine,
        dotAll: _dotAll,
        unicode: _unicode,
        onResult: (result) {
          _stopRun = null;
          _result = result;
          notifyListeners();
        },
      );
    }
    notifyListeners();
  }

  @override
  void dispose() {
    _stopRun?.call();
    super.dispose();
  }
}
