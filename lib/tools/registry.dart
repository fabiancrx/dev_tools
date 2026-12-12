import 'dart:convert';

import 'package:dash_tools/common/clipboard/clipboard_detector.dart';
import 'package:dash_tools/l10n/l10n.dart';
import 'package:dash_tools/tools/base64/base64_converter_screen.dart';
import 'package:dash_tools/tools/base64/base64_image_converter_screen.dart';
import 'package:dash_tools/tools/case_converter/case_converter_screen.dart';
import 'package:dash_tools/tools/cron_expression/cron_expression_screen.dart';
import 'package:dash_tools/tools/hash_generator/hash_generator_screen.dart';
import 'package:dash_tools/tools/hex_text/hex_text_screen.dart';
import 'package:dash_tools/tools/http_status/http_status_screen.dart';
import 'package:dash_tools/tools/json/json_escape_screen.dart';
import 'package:dash_tools/tools/json/json_formatter_screen.dart';
import 'package:dash_tools/tools/jwt/jwt_screen.dart';
import 'package:dash_tools/tools/number_converter/number_converter_screen.dart';
import 'package:dash_tools/tools/json_yaml/json_yaml_converter_screen.dart';
import 'package:dash_tools/tools/html_entity/html_entity_screen.dart';
import 'package:dash_tools/tools/mac_address/mac_address_screen.dart';
import 'package:dash_tools/tools/mime_lookup/mime_lookup_screen.dart';
import 'package:dash_tools/tools/quick_transforms.dart';
import 'package:dash_tools/tools/regex_tester/regex_tester_screen.dart';
import 'package:dash_tools/tools/docker/docker_run_to_compose_screen.dart';
import 'package:dash_tools/tools/wifi_qr/wifi_qr_screen.dart';
import 'package:dash_tools/tools/qr_code/qr_code_screen.dart';
import 'package:dash_tools/tools/query_string/query_string_screen.dart';
import 'package:dash_tools/tools/xml/xml_formatter_screen.dart';
import 'package:dash_tools/tools/yaml/yaml_formatter_screen.dart';
import 'package:dash_tools/tools/string_inspector/string_inspector_screen.dart';
import 'package:dash_tools/tools/unix_timestamp/unix_timestamp_screen.dart';
import 'package:dash_tools/tools/url_encoder/url_encoder_screen.dart';
import 'package:dash_tools/tools/uuid_generator/uuid_generator_screen.dart';
import 'package:flutter/material.dart';

enum ToolCategory { encoders, formatters, converters, generators, inspectors, network, reference }

extension ToolCategoryX on ToolCategory {
  String displayName(AppLocalizations l10n) => switch (this) {
    ToolCategory.encoders => l10n.categoryEncoders,
    ToolCategory.formatters => l10n.categoryFormatters,
    ToolCategory.converters => l10n.categoryConverters,
    ToolCategory.generators => l10n.categoryGenerators,
    ToolCategory.inspectors => l10n.categoryInspectors,
    ToolCategory.network => l10n.categoryNetwork,
    ToolCategory.reference => l10n.categoryReference,
  };
}

/// Returns the "obvious" transform of [input] for this tool — used by tray
/// quick-actions and Instant Replace Clipboard. Should be pure, side-effect
/// free, and never throw (return null on failure).
typedef QuickTransform = String? Function(String input);

class ToolDescriptor {
  final String id;
  final String Function(BuildContext) name;
  final String Function(BuildContext) description;
  final ToolCategory category;
  final IconData icon;
  final WidgetBuilder builder;
  final List<String> aliases;
  final ClipboardDetector? detector;

  /// Builds the tool already loaded with text its [detector] matched. Null for
  /// tools that take no input.
  final Widget Function(String input)? openWith;

  /// Optional one-shot transform for tray Quick Actions. If null, the tool
  /// has no obvious "do the default thing" behavior (e.g. needs a config choice).
  final QuickTransform? quickTransform;

  const ToolDescriptor({
    required this.id,
    required this.name,
    required this.description,
    required this.category,
    required this.icon,
    required this.builder,
    this.aliases = const [],
    this.detector,
    this.openWith,
    this.quickTransform,
  });
}

final List<ToolDescriptor> toolRegistry = [
  ToolDescriptor(
    id: 'base64_text',
    name: (ctx) => ctx.l10n.toolName('base64_text'),
    description: (ctx) => ctx.l10n.toolDescription('base64_text'),
    category: ToolCategory.encoders,
    icon: Icons.abc,
    builder: (ctx) => const Base64ConverterScreen(),
    openWith: (input) => Base64ConverterScreen(initialInput: input),
    aliases: ['b64', 'encode', 'decode', 'decoder', 'decodificador'],
    detector: const _Base64TextDetector(),
    quickTransform: base64Quick,
  ),
  ToolDescriptor(
    id: 'json_formatter',
    name: (ctx) => ctx.l10n.toolName('json_formatter'),
    description: (ctx) => ctx.l10n.toolDescription('json_formatter'),
    category: ToolCategory.formatters,
    icon: Icons.data_object,
    builder: (ctx) => const JsonFormatterScreen(key: ValueKey('json_formatter')),
    openWith: (input) => JsonFormatterScreen(key: const ValueKey('json_formatter'), initialInput: input),
    aliases: ['json', 'prettify', 'minify', 'format'],
    detector: const _JsonDetector(matchConfidence: 0.6),
    quickTransform: jsonFormatQuick,
  ),
  ToolDescriptor(
    id: 'base64_image',
    name: (ctx) => ctx.l10n.toolName('base64_image'),
    description: (ctx) => ctx.l10n.toolDescription('base64_image'),
    category: ToolCategory.encoders,
    icon: Icons.image_outlined,
    builder: (ctx) => const Base64ImageConverterScreen(),
    aliases: ['image', 'img', 'b64img', 'decoder', 'decodificador de imágenes'],
    // TODO detector: detect PNG/JPEG base64 data-URI patterns
    detector: null,
  ),
  ToolDescriptor(
    id: 'number_base',
    name: (ctx) => ctx.l10n.toolName('number_base'),
    description: (ctx) => ctx.l10n.toolDescription('number_base'),
    category: ToolCategory.converters,
    icon: Icons.numbers,
    builder: (ctx) => const NumberConverterScreen(),
    aliases: ['hex', 'binary', 'octal', 'decimal', 'radix', 'convertidor de números'],
    detector: null,
  ),
  ToolDescriptor(
    id: 'hex_ascii',
    name: (ctx) => ctx.l10n.toolName('hex_ascii'),
    description: (ctx) => ctx.l10n.toolDescription('hex_ascii'),
    category: ToolCategory.converters,
    icon: Icons.hexagon_outlined,
    builder: (ctx) => const HexTextScreen(),
    openWith: (input) => HexTextScreen(initialInput: input),
    aliases: ['hex', 'ascii', 'text', 'hex to ascii', 'hex a ascii'],
    detector: const _HexAsciiDetector(),
    quickTransform: hexAsciiQuick,
  ),
  ToolDescriptor(
    id: 'json_escape',
    name: (ctx) => ctx.l10n.toolName('json_escape'),
    description: (ctx) => ctx.l10n.toolDescription('json_escape'),
    category: ToolCategory.formatters,
    icon: Icons.text_snippet_outlined,
    builder: (ctx) => const JsonConverterScreen(key: ValueKey('json_escape')),
    aliases: ['escape', 'unescape', 'json string', 'desescapado'],
    detector: const _JsonDetector(matchConfidence: 0.4),
  ),
  ToolDescriptor(
    id: 'jwt_debugger',
    name: (ctx) => ctx.l10n.toolName('jwt_debugger'),
    description: (ctx) => ctx.l10n.toolDescription('jwt_debugger'),
    category: ToolCategory.inspectors,
    icon: Icons.security_outlined,
    builder: (ctx) => const JwtScreen(),
    openWith: (input) => JwtScreen(initialInput: input),
    aliases: ['jwt', 'token', 'bearer', 'debugger', 'depurador'],
    detector: const _JwtDetector(),
    quickTransform: jwtQuick,
  ),
  // Sprint 1 tools
  ToolDescriptor(
    id: 'url_encoder',
    name: (ctx) => ctx.l10n.toolName('url_encoder'),
    description: (ctx) => ctx.l10n.toolDescription('url_encoder'),
    category: ToolCategory.encoders,
    icon: Icons.link,
    builder: (_) => const UrlEncoderScreen(),
    openWith: (input) => UrlEncoderScreen(initialInput: input),
    aliases: ['url', 'encode', 'decode', 'percent', 'uri', 'decoder', 'decodificador'],
    detector: const _UrlEncodedDetector(),
    quickTransform: urlQuick,
  ),
  ToolDescriptor(
    id: 'unix_timestamp',
    name: (ctx) => ctx.l10n.toolName('unix_timestamp'),
    description: (ctx) => ctx.l10n.toolDescription('unix_timestamp'),
    category: ToolCategory.converters,
    icon: Icons.schedule,
    builder: (_) => const UnixTimestampScreen(),
    openWith: (input) => UnixTimestampScreen(initialInput: input),
    aliases: ['timestamp', 'epoch', 'date', 'time', 'iso', 'unix', 'marca de tiempo'],
    detector: const _UnixTimestampDetector(),
  ),
  ToolDescriptor(
    id: 'query_string',
    name: (ctx) => ctx.l10n.toolName('query_string'),
    description: (ctx) => ctx.l10n.toolDescription('query_string'),
    category: ToolCategory.converters,
    icon: Icons.question_mark,
    builder: (_) => const QueryStringScreen(),
    openWith: (input) => QueryStringScreen(initialInput: input),
    aliases: ['query', 'params', 'url params', 'qs', 'parser', 'analizador de cadena de consulta'],
    detector: const _QueryStringDetector(),
  ),
  ToolDescriptor(
    id: 'string_inspector',
    name: (ctx) => ctx.l10n.toolName('string_inspector'),
    description: (ctx) => ctx.l10n.toolDescription('string_inspector'),
    category: ToolCategory.inspectors,
    icon: Icons.manage_search,
    builder: (_) => const StringInspectorScreen(),
    aliases: ['chars', 'bytes', 'words', 'lines', 'count', 'stats', 'inspector de cadenas'],
    detector: null,
  ),
  ToolDescriptor(
    id: 'uuid_generator',
    name: (ctx) => ctx.l10n.toolName('uuid_generator'),
    description: (ctx) => ctx.l10n.toolDescription('uuid_generator'),
    category: ToolCategory.generators,
    icon: Icons.fingerprint,
    builder: (_) => const UuidGeneratorScreen(),
    aliases: ['uuid', 'ulid', 'guid', 'id', 'random id', 'generador de uuid'],
    detector: const _UuidDetector(),
  ),
  ToolDescriptor(
    id: 'hash_generator',
    name: (ctx) => ctx.l10n.toolName('hash_generator'),
    description: (ctx) => ctx.l10n.toolDescription('hash_generator'),
    category: ToolCategory.generators,
    icon: Icons.tag,
    builder: (_) => const HashGeneratorScreen(),
    aliases: ['hash', 'md5', 'sha', 'sha256', 'hmac', 'checksum', 'generador de hash'],
    detector: null,
  ),
  ToolDescriptor(
    id: 'case_converter',
    name: (ctx) => ctx.l10n.toolName('case_converter'),
    description: (ctx) => ctx.l10n.toolDescription('case_converter'),
    category: ToolCategory.converters,
    icon: Icons.text_fields,
    builder: (_) => const CaseConverterScreen(),
    aliases: ['case', 'camel', 'snake', 'kebab', 'pascal', 'title', 'convertidor de case'],
    detector: null,
  ),
  ToolDescriptor(
    id: 'http_status',
    name: (ctx) => ctx.l10n.toolName('http_status'),
    description: (ctx) => ctx.l10n.toolDescription('http_status'),
    category: ToolCategory.reference,
    icon: Icons.http,
    builder: (_) => const HttpStatusScreen(),
    aliases: ['http', '404', '200', '500', 'status', 'codes', 'códigos de estado'],
    detector: null,
  ),
  ToolDescriptor(
    id: 'cron_expression',
    name: (ctx) => ctx.l10n.toolName('cron_expression'),
    description: (ctx) => ctx.l10n.toolDescription('cron_expression'),
    category: ToolCategory.generators,
    icon: Icons.repeat,
    builder: (_) => const CronExpressionScreen(),
    openWith: (input) => CronExpressionScreen(initialInput: input),
    aliases: ['cron', 'schedule', 'crontab', 'expression', 'expresión'],
    detector: const _CronDetector(),
  ),
  ToolDescriptor(
    id: 'qr_code',
    name: (ctx) => ctx.l10n.toolName('qr_code'),
    description: (ctx) => ctx.l10n.toolDescription('qr_code'),
    category: ToolCategory.generators,
    icon: Icons.qr_code,
    builder: (_) => const QrCodeScreen(),
    aliases: ['qr', 'barcode', 'scan', 'generador de código'],
    detector: null,
  ),
  ToolDescriptor(
    id: 'xml_formatter',
    name: (ctx) => ctx.l10n.toolName('xml_formatter'),
    description: (ctx) => ctx.l10n.toolDescription('xml_formatter'),
    category: ToolCategory.formatters,
    icon: Icons.code,
    builder: (_) => const XmlFormatterScreen(),
    openWith: (input) => XmlFormatterScreen(initialInput: input),
    aliases: ['xml', 'prettify', 'format', 'minify'],
    detector: const _XmlDetector(),
  ),
  ToolDescriptor(
    id: 'yaml_formatter',
    name: (ctx) => ctx.l10n.toolName('yaml_formatter'),
    description: (ctx) => ctx.l10n.toolDescription('yaml_formatter'),
    category: ToolCategory.formatters,
    icon: Icons.article_outlined,
    builder: (_) => const YamlFormatterScreen(),
    openWith: (input) => YamlFormatterScreen(initialInput: input),
    aliases: ['yaml', 'yml', 'format'],
    detector: const _YamlDetector(),
  ),
  ToolDescriptor(
    id: 'json_yaml_converter',
    name: (ctx) => ctx.l10n.toolName('json_yaml_converter'),
    description: (ctx) => ctx.l10n.toolDescription('json_yaml_converter'),
    category: ToolCategory.converters,
    icon: Icons.swap_horiz,
    builder: (_) => const JsonYamlConverterScreen(),
    aliases: ['json', 'yaml', 'convert', 'json to yaml', 'yaml to json'],
    detector: null,
  ),
  ToolDescriptor(
    id: 'mime_lookup',
    name: (ctx) => ctx.l10n.toolName('mime_lookup'),
    description: (ctx) => ctx.l10n.toolDescription('mime_lookup'),
    category: ToolCategory.reference,
    icon: Icons.find_in_page_outlined,
    builder: (_) => const MimeLookupScreen(),
    aliases: ['mime', 'content-type', 'media type', 'file type', 'extension'],
    detector: null,
  ),
  ToolDescriptor(
    id: 'mac_address',
    name: (ctx) => ctx.l10n.toolName('mac_address'),
    description: (ctx) => ctx.l10n.toolDescription('mac_address'),
    category: ToolCategory.network,
    icon: Icons.device_hub_outlined,
    builder: (_) => const MacAddressScreen(),
    aliases: ['mac', 'oui', 'vendor', 'ethernet', 'hardware address'],
    detector: null,
  ),
  ToolDescriptor(
    id: 'html_entity',
    name: (ctx) => ctx.l10n.toolName('html_entity'),
    description: (ctx) => ctx.l10n.toolDescription('html_entity'),
    category: ToolCategory.encoders,
    icon: Icons.html,
    builder: (_) => const HtmlEntityScreen(),
    openWith: (input) => HtmlEntityScreen(initialInput: input),
    aliases: ['html', 'entity', 'encode', 'decode', 'escape', '&amp;', '&lt;', 'decoder', 'decodificador de entidades'],
    detector: const _HtmlEntityDetector(),
    quickTransform: htmlEntityQuick,
  ),
  ToolDescriptor(
    id: 'regex_tester',
    name: (ctx) => ctx.l10n.toolName('regex_tester'),
    description: (ctx) => ctx.l10n.toolDescription('regex_tester'),
    category: ToolCategory.inspectors,
    icon: Icons.search,
    builder: (_) => const RegexTesterScreen(),
    openWith: (input) => RegexTesterScreen(initialInput: input),
    aliases: ['regex', 'regexp', 'pattern', 'match', 'test', 'tester', 'probador de expresiones regulares'],
    detector: const _RegexDetector(),
  ),
  ToolDescriptor(
    id: 'wifi_qr',
    name: (ctx) => ctx.l10n.toolName('wifi_qr'),
    description: (ctx) => ctx.l10n.toolDescription('wifi_qr'),
    category: ToolCategory.generators,
    icon: Icons.wifi,
    builder: (_) => const WifiQrScreen(),
    aliases: ['wifi', 'qr code', 'código qr', 'wireless', 'network', 'wpa'],
    detector: null,
  ),
  ToolDescriptor(
    id: 'docker_run_compose',
    name: (ctx) => ctx.l10n.toolName('docker_run_compose'),
    description: (ctx) => ctx.l10n.toolDescription('docker_run_compose'),
    category: ToolCategory.converters,
    icon: Icons.dock_outlined,
    builder: (_) => const DockerRunToComposeScreen(),
    openWith: (input) => DockerRunToComposeScreen(initialInput: input),
    aliases: ['docker', 'compose', 'container', 'docker run', 'docker-compose', 'docker run → compose'],
    detector: const _DockerRunDetector(),
  ),
];

// ---------------------------------------------------------------------------
// Detector implementations
// ---------------------------------------------------------------------------

class _Base64TextDetector implements ClipboardDetector {
  const _Base64TextDetector();

  @override
  double confidence(String input) {
    final trimmed = input.trim();
    if (trimmed.isEmpty || trimmed.length % 4 != 0) return 0.0;
    if (!RegExp(r'^[A-Za-z0-9+/=]+$').hasMatch(trimmed)) return 0.0;
    // Longer strings are more likely intentional; short ones could be coincidental
    final lengthScore = (trimmed.length / 200.0).clamp(0.0, 0.25);
    // Bonus if it decodes to readable UTF-8 rather than binary
    double decodeBonus = 0.0;
    try {
      utf8.decode(base64.decode(trimmed));
      decodeBonus = 0.1;
    } catch (_) {}
    return (0.15 + lengthScore + decodeBonus).clamp(0.0, 0.5);
  }
}

class _JwtDetector implements ClipboardDetector {
  const _JwtDetector();

  static String _pad(String s) {
    switch (s.length % 4) {
      case 2:
        return '$s==';
      case 3:
        return '$s=';
      default:
        return s;
    }
  }

  @override
  double confidence(String input) {
    final parts = input.trim().split('.');
    if (parts.length != 3 || !parts[0].startsWith('eyJ')) return 0.0;
    double score = 0.6;
    // Each part that decodes to valid JSON adds confidence
    for (final part in [parts[0], parts[1]]) {
      try {
        jsonDecode(utf8.decode(base64Url.decode(_pad(part))));
        score += 0.2;
      } catch (_) {}
    }
    return score.clamp(0.0, 1.0);
  }
}

class _JsonDetector implements ClipboardDetector {
  const _JsonDetector({required this.matchConfidence});

  final double matchConfidence;

  @override
  double confidence(String input) {
    try {
      final decoded = jsonDecode(input);
      // Non-empty objects and arrays are unambiguously JSON; primitives less so
      final factor = switch (decoded) {
        Map<String, dynamic> m when m.isNotEmpty => 1.0,
        List<dynamic> l when l.isNotEmpty => 1.0,
        _ => 0.5,
      };
      return matchConfidence * factor;
    } catch (_) {
      return 0.0;
    }
  }
}

class _HexAsciiDetector implements ClipboardDetector {
  const _HexAsciiDetector();

  // Common cryptographic hash lengths in hex chars
  static const _hashLengths = {32, 40, 64, 128};

  @override
  double confidence(String input) {
    final cleaned = input.replaceAll(RegExp(r'\s+'), '');
    if (cleaned.isEmpty || cleaned.length % 2 != 0) return 0.0;
    if (!RegExp(r'^[0-9a-fA-F]+$').hasMatch(cleaned)) return 0.0;
    // Known hash lengths get a confidence bump (MD5=32, SHA1=40, SHA256=64, SHA512=128)
    if (_hashLengths.contains(cleaned.length)) return 0.6;
    // Otherwise scale with length: longer strings are more likely intentional
    return (0.2 + (cleaned.length / 200.0).clamp(0.0, 0.25)).clamp(0.0, 0.45);
  }
}

class _UrlEncodedDetector implements ClipboardDetector {
  const _UrlEncodedDetector();

  @override
  double confidence(String input) {
    final trimmed = input.trim();
    if (trimmed.isEmpty) return 0.0;
    final matches = RegExp(r'%[0-9A-Fa-f]{2}').allMatches(trimmed);
    if (matches.isEmpty) return 0.0;
    // Ratio of percent-encoded chars (3 chars each = 1 encoded byte) to total length
    final encodedChars = matches.length * 3;
    final ratio = encodedChars / trimmed.length;
    return (0.4 + ratio * 0.45).clamp(0.0, 0.85);
  }
}

class _UnixTimestampDetector implements ClipboardDetector {
  const _UnixTimestampDetector();

  @override
  double confidence(String input) {
    final trimmed = input.trim();
    final n = int.tryParse(trimmed);
    if (n == null || n < 0) return 0.0;
    final nowSeconds = DateTime.now().millisecondsSinceEpoch ~/ 1000;
    // Seconds range: expect 9–11 digits to avoid tiny numbers being false positives
    if (trimmed.length >= 9 && n <= 4102444800) {
      final ageDays = (n - nowSeconds).abs() / 86400;
      // Full confidence within ~5 years, decays to 0.4 at ~50 years from now
      final recency = (1.0 - ageDays / 18250).clamp(0.0, 1.0);
      return (0.4 + recency * 0.4).clamp(0.0, 0.8);
    }
    // Milliseconds range: 12–13 digits
    if (trimmed.length >= 12 && n <= 4102444800000) {
      final ageDays = (n - nowSeconds * 1000).abs() / 86400000;
      final recency = (1.0 - ageDays / 18250).clamp(0.0, 1.0);
      return (0.35 + recency * 0.4).clamp(0.0, 0.75);
    }
    return 0.0;
  }
}

class _QueryStringDetector implements ClipboardDetector {
  const _QueryStringDetector();

  @override
  double confidence(String input) {
    final trimmed = input.trim();
    if (trimmed.isEmpty || trimmed.startsWith('{')) return 0.0;
    final withoutLeadingQ = trimmed.startsWith('?') ? trimmed.substring(1) : trimmed;
    if (!RegExp(r'^[^&=\s]+=.+(&[^&=\s]+=.*)*$').hasMatch(withoutLeadingQ)) return 0.0;
    // More key=value pairs → higher confidence it's an actual query string
    final pairs = withoutLeadingQ.split('&').length;
    if (pairs >= 4) return 0.70;
    if (pairs >= 2) return 0.55;
    return 0.40; // single pair is ambiguous
  }
}

class _UuidDetector implements ClipboardDetector {
  const _UuidDetector();

  static final _uuidRegex = RegExp(
    r'^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-([0-9a-fA-F])[0-9a-fA-F]{3}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$',
  );

  @override
  double confidence(String input) {
    final match = _uuidRegex.firstMatch(input.trim());
    if (match == null) return 0.0;
    final version = int.tryParse(match.group(1)!, radix: 16) ?? 0;
    // RFC 4122 versions 1–7 are well-known; anything else is unusual
    return (version >= 1 && version <= 7) ? 0.9 : 0.75;
  }
}

class _CronDetector implements ClipboardDetector {
  const _CronDetector();

  @override
  double confidence(String input) {
    final parts = input.trim().split(RegExp(r'\s+'));
    if (parts.length != 5) return 0.0;
    if (!RegExp(r'^[\d*/,\-]+$').hasMatch(parts[0]) || !RegExp(r'^[\d*/,\-]+$').hasMatch(parts[1])) return 0.0;
    // Specific (non-wildcard) fields and complex patterns (with , - /) add confidence
    final specific = parts.where((p) => p != '*').length;
    final complex = parts.where((p) => p.contains(RegExp(r'[,\-/]'))).length;
    return (0.35 + specific * 0.07 + complex * 0.08).clamp(0.0, 0.80);
  }
}

class _XmlDetector implements ClipboardDetector {
  const _XmlDetector();

  @override
  double confidence(String input) {
    final trimmed = input.trim();
    final hasDeclaration = trimmed.startsWith('<?xml');
    final hasTagStructure = trimmed.startsWith('<') && trimmed.endsWith('>');
    if (!hasDeclaration && !hasTagStructure) return 0.0;
    double score = 0.4;
    if (hasDeclaration) score += 0.25;
    // Each opening element tag adds a bit of confidence (capped so even large docs don't go wild)
    final openTags = RegExp(r'<[a-zA-Z][^/!?][^>]*[^/]>').allMatches(trimmed).length;
    score += (openTags * 0.06).clamp(0.0, 0.20);
    return score.clamp(0.0, 0.85);
  }
}

class _YamlDetector implements ClipboardDetector {
  const _YamlDetector();

  @override
  double confidence(String input) {
    final trimmed = input.trim();
    if (trimmed.isEmpty || trimmed.startsWith('{') || trimmed.startsWith('[')) return 0.0;
    final keyMatches = RegExp(r'^[a-zA-Z_][a-zA-Z0-9_]*\s*:', multiLine: true).allMatches(trimmed);
    if (keyMatches.isEmpty) return 0.0;
    final keyCount = keyMatches.length;
    final lineCount = trimmed.split('\n').length;
    // More key:value lines relative to total lines = higher confidence
    final keyRatio = keyCount / lineCount;
    return (0.2 + keyCount * 0.07 + keyRatio * 0.15).clamp(0.0, 0.60);
  }
}

class _HtmlEntityDetector implements ClipboardDetector {
  const _HtmlEntityDetector();

  @override
  double confidence(String input) {
    final trimmed = input.trim();
    if (trimmed.isEmpty) return 0.0;
    final matches = RegExp(r'&(?:#\d+|#x[0-9a-fA-F]+|[a-zA-Z][a-zA-Z0-9]*);').allMatches(trimmed);
    if (matches.isEmpty) return 0.0;
    // Ratio of chars consumed by entity patterns to total length
    final entityChars = matches.fold<int>(0, (sum, m) => sum + m.end - m.start);
    final ratio = entityChars / trimmed.length;
    return (0.3 + ratio * 0.45).clamp(0.0, 0.75);
  }
}

class _DockerRunDetector implements ClipboardDetector {
  const _DockerRunDetector();

  @override
  double confidence(String input) {
    final trimmed = input.trim();
    if (!trimmed.startsWith('docker run ') && !trimmed.startsWith('docker container run ')) return 0.0;
    // More flags/options → higher confidence it's a real docker command
    final flags = RegExp(r'\s--?\w+').allMatches(trimmed).length;
    return (0.70 + flags * 0.05).clamp(0.0, 0.95);
  }
}

class _RegexDetector implements ClipboardDetector {
  const _RegexDetector();

  @override
  double confidence(String input) {
    final trimmed = input.trim();
    final match = RegExp(r'^/([^/]+)/([gimsuy]*)$').firstMatch(trimmed);
    if (match == null) return 0.0;
    final pattern = match.group(1)!;
    final flags = match.group(2)!;
    // Regex metacharacters make it unambiguously a regex (vs a file path)
    final metachars = RegExp(r'[\^\$\+\*\?\[\]\{\}\|\(\)\\]').allMatches(pattern).length;
    final flagBonus = flags.isNotEmpty ? 0.10 : 0.0;
    return (0.20 + (metachars * 0.06).clamp(0.0, 0.30) + flagBonus).clamp(0.0, 0.60);
  }
}
