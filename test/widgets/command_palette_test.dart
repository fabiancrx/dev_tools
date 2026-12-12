import 'package:dash_tools/app/command_palette.dart';
import 'package:dash_tools/l10n/l10n.dart';
import 'package:dash_tools/tools/registry.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/test_app.dart';

// The longer names the tools had before. They say what people look for, so
// they have to keep finding the tool.
const _descriptiveNames = {
  'base64_text': ('BASE 64 encoder decoder', 'Codificador decodificador BASE 64'),
  'json_formatter': ('JSON formatter', 'Formateador JSON'),
  'base64_image': ('BASE 64 Image encoder decoder', 'Codificador decodificador de imágenes BASE 64'),
  'number_base': ('Number Converter', 'Convertidor de números'),
  'hex_ascii': ('Hex to ASCII', 'Hex a ASCII'),
  'json_escape': ('JSON escape unescape', 'Escapado desescapado JSON'),
  'jwt_debugger': ('JWT Debugger', 'Depurador JWT'),
  'url_encoder': ('URL Encoder Decoder', 'Codificador Decodificador URL'),
  'unix_timestamp': ('Unix Timestamp', 'Marca de tiempo Unix'),
  'query_string': ('Query String Parser', 'Analizador de cadena de consulta'),
  'string_inspector': ('String Inspector', 'Inspector de cadenas'),
  'uuid_generator': ('UUID Generator', 'Generador de UUID'),
  'hash_generator': ('Hash Generator', 'Generador de Hash'),
  'case_converter': ('Case Converter', 'Convertidor de Case'),
  'http_status': ('HTTP Status Codes', 'Códigos de estado HTTP'),
  'cron_expression': ('Cron Expression', 'Expresión Cron'),
  'qr_code': ('QR Code Generator', 'Generador de código QR'),
  'xml_formatter': ('XML Formatter', 'Formateador XML'),
  'yaml_formatter': ('YAML Formatter', 'Formateador YAML'),
  'mime_lookup': ('MIME Types', 'Tipos MIME'),
  'mac_address': ('MAC Address', 'Dirección MAC'),
  'html_entity': ('HTML Entity Encode Decode', 'Codificador decodificador de entidades HTML'),
  'regex_tester': ('Regex Tester', 'Probador de Expresiones Regulares'),
  'wifi_qr': ('WiFi QR Code', 'Código QR WiFi'),
  'docker_run_compose': ('Docker Run → Compose', 'Docker Run → Compose'),
};

void main() {
  setUp(setUpTestEnv);

  for (final (lang, name) in [('en', ((String, String) n) => n.$1), ('es', ((String, String) n) => n.$2)]) {
    testWidgets('descriptive names find the tools in $lang', (tester) async {
      setUpView(tester);
      tester.platformDispatcher.localesTestValue = [Locale(lang)];
      addTearDown(tester.platformDispatcher.clearLocalesTestValue);
      await tester.pumpWidget(testApp(CommandPalette(allTools: toolRegistry, hiddenIds: const {}, onSelect: (_) {})));
      final l10n = lookupAppLocalizations(Locale(lang));
      for (final MapEntry(key: id, value: names) in _descriptiveNames.entries) {
        await tester.enterText(find.byType(TextField), name(names));
        await tester.pump();
        expect(
          find.descendant(of: find.byType(ListView), matching: find.text(l10n.toolName(id))),
          findsWidgets,
          reason: '"${name(names)}" should find $id',
        );
      }
    });
  }

  testWidgets('every word has to match', (tester) async {
    setUpView(tester);
    await tester.pumpWidget(testApp(CommandPalette(allTools: toolRegistry, hiddenIds: const {}, onSelect: (_) {})));
    await tester.enterText(find.byType(TextField), 'json formatter');
    await tester.pump();
    expect(find.descendant(of: find.byType(ListView), matching: find.text('JSON')), findsOneWidget);
    expect(find.descendant(of: find.byType(ListView), matching: find.text('XML')), findsNothing);
  });
}
