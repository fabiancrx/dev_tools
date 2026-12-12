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

/// A number kept as written in its source, since an int or double may not be
/// able to hold it.
class JsonNumber {
  const JsonNumber(this.literal);
  final String literal;

  @override
  String toString() => literal;
}

/// Like [jsonDecode], but numbers come out as [JsonNumber].
/// Throws [FormatException] on invalid JSON.
dynamic decodeJsonExact(String source) {
  jsonDecode(source); // validates; the parsing below relies on it

  final tokens = _token.allMatches(source).map((m) => m[0]!).toList();
  var i = 0;
  dynamic next() {
    final token = tokens[i++];
    switch (token) {
      case '{':
        final map = <String, dynamic>{};
        while (tokens[i] != '}') {
          if (tokens[i] == ',') i++;
          final key = jsonDecode(tokens[i]) as String;
          i += 2; // the key and the colon
          map[key] = next();
        }
        i++;
        return map;
      case '[':
        final list = <dynamic>[];
        while (tokens[i] != ']') {
          if (tokens[i] == ',') i++;
          list.add(next());
        }
        i++;
        return list;
      default:
        final value = jsonDecode(token);
        return value is num ? JsonNumber(token) : value;
    }
  }

  return next();
}

/// Like [jsonEncode], but writes each [JsonNumber] in [value] as it is.
String encodeJsonExact(dynamic value, {String? indent = '  '}) {
  String compact(dynamic value) => switch (value) {
    JsonNumber() => value.literal,
    Map() => '{${value.entries.map((e) => '${jsonEncode(e.key)}:${compact(e.value)}').join(',')}}',
    List() => '[${value.map(compact).join(',')}]',
    _ => jsonEncode(value),
  };
  return formatJson(compact(value), indent: indent);
}

/// A string, a structural character, or a number/true/false/null literal.
final _token = RegExp(r'"[^"\\]*(?:\\.[^"\\]*)*"|[{}\[\],:]|[^\s{}\[\],:"]+');
