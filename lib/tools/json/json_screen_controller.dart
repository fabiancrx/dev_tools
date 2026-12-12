import 'dart:convert';

import 'package:dash_tools/tools/json/json_formatter.dart';
import 'package:flutter/foundation.dart';
import 'package:json_path/json_path.dart';

sealed class JsonFormatResult {
  const JsonFormatResult();
}

class JsonFormatSuccess extends JsonFormatResult {
  const JsonFormatSuccess(this.output);
  final String output;
}

class JsonFormatError extends JsonFormatResult {
  const JsonFormatError({required this.message, required this.line, required this.col});
  final String message;
  final int line;
  final int col;
}

class JsonPageController extends ChangeNotifier {
  JsonMode _mode = JsonMode.twoSpaces;
  JsonMode get mode => _mode;

  String get sample => kSampleJson;

  JsonFormatResult process(String raw) {
    try {
      return JsonFormatSuccess(formatJson(raw, indent: _mode.indent));
    } on FormatException catch (e) {
      final (line, col) = e.offset != null ? _offsetToLineCol(raw, e.offset!) : (1, 1);
      return JsonFormatError(message: e.message, line: line, col: col);
    }
  }

  /// Runs [expression] against [rawJson] and returns the matched values as
  /// formatted JSON. Throws on invalid JSON or invalid expression.
  String queryJson(String rawJson, String expression) {
    // Filters need real numbers to compare, so match on those, then take the
    // same places from the exact document.
    final matches = JsonPath(expression).read(jsonDecode(rawJson));
    final exact = decodeJsonExact(rawJson);
    final results = matches.map((m) => m.pointer.read(exact)).toList();
    return encodeJsonExact(results.length == 1 ? results.first : results, indent: _mode.indent);
  }

  void changeMode(JsonMode? mode) {
    if (mode == null || mode == _mode) return;
    _mode = mode;
    notifyListeners();
  }

  (int line, int col) _offsetToLineCol(String source, int offset) {
    final before = source.substring(0, offset.clamp(0, source.length));
    final lines = before.split('\n');
    return (lines.length, lines.last.length + 1);
  }
}

enum JsonMode {
  minify,
  twoSpaces('  '),
  fourSpaces('    '),
  tab('\t');

  final String? indent;
  const JsonMode([this.indent]);
}

const kSampleJson = r'''{
    "widget": {
    "debug": "on",
    "window": {
        "title": "Sample Konfabulator Widget",
        "name": "main_window",
        "width": 500,
        "height": 500
    },
    "image": {
        "src": "Images/Sun.png",
        "name": "sun1",
        "hOffset": 250,
        "vOffset": 250,
        "alignment": "center"
    },
    "text": {
        "data": "Click Here",
        "size": 36,
        "style": "bold",
        "name": "text1",
        "hOffset": 250,
        "vOffset": 100,
        "alignment": "center",
        "onMouseUp": "sun1.opacity = (sun1.opacity / 100) * 90;"
    }
}}
    ''';
