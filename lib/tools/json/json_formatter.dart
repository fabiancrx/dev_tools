import 'dart:convert';

/// Re-indents [source], or minifies it when [indent] is null.
///
/// Works on the text rather than decoding and re-encoding it, so literals come
/// out exactly as written: decoding would round numbers that don't fit an int
/// or double and drop duplicate keys. Throws [FormatException] on invalid JSON.
String formatJson(String source, {String? indent = '  '}) {
  jsonDecode(source); // validates; the scan below relies on it

  final out = StringBuffer();
  var depth = 0;
  void newLine() {
    if (indent != null) out.write('\n${indent * depth}');
  }

  final tokens = _token.allMatches(source).map((m) => m[0]!).toList();
  for (var i = 0; i < tokens.length; i++) {
    final token = tokens[i];
    switch (token) {
      case '{' || '[':
        out.write(token);
        if (tokens[i + 1] == '}' || tokens[i + 1] == ']') {
          out.write(tokens[++i]);
        } else {
          depth++;
          newLine();
        }
      case '}' || ']':
        depth--;
        newLine();
        out.write(token);
      case ',':
        out.write(token);
        newLine();
      case ':':
        out.write(indent == null ? ':' : ': ');
      default:
        out.write(token);
    }
  }
  return out.toString();
}

/// A string, a structural character, or a number/true/false/null literal.
final _token = RegExp(r'"[^"\\]*(?:\\.[^"\\]*)*"|[{}\[\],:]|[^\s{}\[\],:"]+');
