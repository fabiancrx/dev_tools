import 'package:dash_tools/tools/json/json_formatter.dart';
import 'package:json2yaml/json2yaml.dart';
import 'package:yaml/yaml.dart';

enum JsonYamlMode { jsonToYaml, yamlToJson }

String convertJsonToYaml(String input) {
  return json2yaml(_withYamlNumbers(decodeJsonExact(input))).trimRight();
}

String convertYamlToJson(String input, {String? indent = '  '}) {
  return encodeJsonExact(_deepConvert(loadYamlNode(input)), indent: indent);
}

dynamic _deepConvert(YamlNode node) => switch (node) {
  YamlMap() => {for (final e in node.nodes.entries) _deepConvert(e.key as YamlNode).toString(): _deepConvert(e.value)},
  YamlList() => [for (final e in node.nodes) _deepConvert(e)],
  // The parsed value may be rounded, so take the number from the source when
  // JSON can write it the same way (unlike 0x10 or +5).
  YamlNode(value: num(), :final span) when _jsonNumber.hasMatch(span.text) => JsonNumber(span.text),
  _ => node.value,
};

final _jsonNumber = RegExp(r'^-?(0|[1-9]\d*)(\.\d+)?([eE][+-]?\d+)?$');

dynamic _withYamlNumbers(dynamic value) => switch (value) {
  Map<String, dynamic>() => value.map((k, v) => MapEntry(k, _withYamlNumbers(v))),
  List() => value.map(_withYamlNumbers).toList(),
  JsonNumber(:final literal) => JsonNumber(_yamlNumber(literal)),
  _ => value,
};

/// YAML 1.1 reads a number with an exponent as a string unless it also has a
/// decimal point and an exponent sign: `1e2` has to be `1.0e+2`.
String _yamlNumber(String literal) {
  final parts = literal.toLowerCase().split('e');
  if (parts.length == 1) return literal;
  final [mantissa, exponent] = parts;
  return '${mantissa.contains('.') ? mantissa : '$mantissa.0'}e${exponent.startsWith(RegExp('[+-]')) ? '' : '+'}$exponent';
}
