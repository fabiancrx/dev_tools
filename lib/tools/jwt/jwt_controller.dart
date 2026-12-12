import 'dart:convert';

import 'package:dash_tools/common/app_logger.dart';
import 'package:dash_tools/common/app_settings.dart';
import 'package:dart_jsonwebtoken/dart_jsonwebtoken.dart';
import 'package:dash_tools/tools/json/json_formatter.dart';
import 'package:dash_tools/tools/jwt/jwt.dart';
import 'package:flutter/foundation.dart';

class JwtController extends ChangeNotifier {
  static const _sampleSecret = 'a-string-secret-at-least-256-bits-long';

  JwtController() {
    if (AppSettings.instance.sampleOnFirstOpen) populate();
  }

  // ── Decode state ──────────────────────────────────────────────────────────

  String _token = '';
  JWT? _jwt;
  String _error = '';
  DateTime? _expirationDate;
  DateTime? _issuedDate;
  DateTime? _notBeforeDate;

  String get token => _token;
  JWT? get jwt => _jwt;
  String get error => _error;

  /// The decoded parts as formatted JSON. Only valid while [jwt] isn't null.
  String get decodedHeaderJson => decodeJwtPart(_token, 0);
  String get decodedPayloadJson => decodeJwtPart(_token, 1);

  DateTime? get expirationDate => _expirationDate;
  DateTime? get issuedDate => _issuedDate;
  DateTime? get notBeforeDate => _notBeforeDate;
  bool get hasToken => _token.isNotEmpty;

  bool get isInsecureAlgorithm {
    if (_jwt == null) return false;
    return (_jwt!.header?['alg'] as String?)?.toLowerCase() == 'none';
  }

  // ── Signature verification ────────────────────────────────────────────────

  String _secret = '';
  bool _isBase64Secret = false;
  bool? _signatureValid; // null = not checked

  String get secret => _secret;
  bool get isBase64Secret => _isBase64Secret;
  bool? get signatureValid => _signatureValid;

  void setSecret(String value) {
    _secret = value;
    _onSecretChanged();
  }

  void setBase64Secret(bool value) {
    _isBase64Secret = value;
    _onSecretChanged();
  }

  // Both tabs share the secret, so the generated token depends on it too.
  void _onSecretChanged() {
    _signatureValid = null;
    if (_jwt != null) _verifySignature();
    _encode();
  }

  void _verifySignature() {
    if (_token.isEmpty || _secret.isEmpty) {
      _signatureValid = null;
      return;
    }
    _signatureValid = verifyJwtSignature(_token, _secret, isBase64Secret: _isBase64Secret);
  }

  // ── Encode state ──────────────────────────────────────────────────────────

  String _headerJson = '{\n  "alg": "HS256",\n  "typ": "JWT"\n}';
  String _payloadJson = '{\n  "sub": "1234567890",\n  "name": "John Doe",\n  "iat": 1516239022\n}';
  String _encodedResult = '';
  String _encodeError = '';
  String _algorithm = 'HS256';

  static const supportedAlgorithms = hmacAlgorithms;

  String get headerJson => _headerJson;
  String get payloadJson => _payloadJson;
  String get encodedResult => _encodedResult;
  String get encodeError => _encodeError;
  String get algorithm => _algorithm;

  bool get isHeaderJsonValid {
    try {
      jsonDecode(_headerJson);
      return true;
    } catch (_) {
      return false;
    }
  }

  bool get isPayloadJsonValid {
    try {
      jsonDecode(_payloadJson);
      return true;
    } catch (_) {
      return false;
    }
  }

  void setHeaderJson(String value) {
    _headerJson = value;
    _syncAlgorithm();
    _encode();
  }

  void setPayloadJson(String value) {
    _payloadJson = value;
    _encode();
  }

  void setAlgorithm(String value) {
    _algorithm = value;
    _updateHeaderAlg();
    _encode();
  }

  // Loads the decoded token's header+payload into the encode editors.
  void editInEncoder() {
    if (_jwt == null) return;
    try {
      _headerJson = decodedHeaderJson;
      _payloadJson = decodedPayloadJson;
      _syncAlgorithm();
      _encode();
    } catch (e, st) {
      log.e('Failed to copy JWT claims to encoder', error: e, stackTrace: st);
    }
    notifyListeners();
  }

  // Keeps the dropdown on the header's `alg`, which is what gets signed.
  void _syncAlgorithm() {
    try {
      final header = jsonDecode(_headerJson);
      if (header case {'alg': final String alg} when supportedAlgorithms.contains(alg)) _algorithm = alg;
    } on FormatException {
      // Mid-edit; _encode reports it.
    }
  }

  void _updateHeaderAlg() {
    try {
      final map = decodeJsonExact(_headerJson) as Map<String, dynamic>;
      map['alg'] = _algorithm;
      _headerJson = encodeJsonExact(map);
    } catch (e) {
      log.w('Could not update alg in JWT header JSON', error: e);
    }
  }

  void _encode() {
    if (_secret.isEmpty) {
      _encodedResult = '';
      _encodeError = '';
      notifyListeners();
      return;
    }
    try {
      _encodedResult = signJwt(_headerJson, _payloadJson, _secret, isBase64Secret: _isBase64Secret);
      _encodeError = '';
    } catch (e) {
      log.w('JWT encode failed', error: e);
      _encodedResult = '';
      _encodeError = e is FormatException ? e.message : e.toString();
    }
    notifyListeners();
  }

  // ── Shared ────────────────────────────────────────────────────────────────

  void populate() {
    final now = DateTime.now();
    final iat = now.millisecondsSinceEpoch ~/ 1000;
    final exp = now.add(const Duration(days: 365)).millisecondsSinceEpoch ~/ 1000;
    final jwt = JWT({'sub': '1234567890', 'name': 'John Doe', 'iat': iat, 'exp': exp});
    _secret = _sampleSecret;
    _token = jwt.sign(SecretKey(_secret));
    _parse();
    _encode();
  }

  void setToken(String value) {
    _token = value;
    _parse();
  }

  void clear() {
    _token = '';
    _jwt = null;
    _error = '';
    _expirationDate = null;
    _issuedDate = null;
    _notBeforeDate = null;
    _signatureValid = null;
    notifyListeners();
  }

  void clearEncode() {
    _headerJson = '{\n  "alg": "HS256",\n  "typ": "JWT"\n}';
    _algorithm = 'HS256';
    _payloadJson = '{\n  "sub": "",\n  "iat": 0\n}';
    _encodedResult = '';
    _encodeError = '';
    notifyListeners();
  }

  void refresh() => notifyListeners();

  void _parse() {
    if (_token.isEmpty) {
      _jwt = null;
      _error = '';
      _expirationDate = null;
      _issuedDate = null;
      _notBeforeDate = null;
      _signatureValid = null;
      notifyListeners();
      return;
    }
    try {
      final decoded = JWT.decode(_token);
      _jwt = decoded;
      _error = '';
      _expirationDate = _extractNumericDate(decoded.payload['exp']);
      _issuedDate = _extractNumericDate(decoded.payload['iat']);
      _notBeforeDate = _extractNumericDate(decoded.payload['nbf']);
      _signatureValid = null;
      if (_secret.isNotEmpty) _verifySignature();
    } catch (e) {
      log.w('JWT decode failed', error: e);
      _jwt = null;
      _error = e.toString();
      _expirationDate = null;
      _issuedDate = null;
      _notBeforeDate = null;
      _signatureValid = null;
    }
    notifyListeners();
  }
}

enum JwtRegisteredClaims {
  iss,
  sub,
  aud,
  exp,
  nbf,
  iat,
  jti;

  const JwtRegisteredClaims();

  String process(MapEntry entry) {
    final s = switch (this) {
      exp || nbf || iat => _extractNumericDate(entry.value),
      _ => entry.value.toString(),
    };
    return s?.toString() ?? '';
  }

  static bool isRegisteredClaim(MapEntry entry) => JwtRegisteredClaims.values.any((c) => c.name == entry.key);

  static JwtRegisteredClaims? fromKey(String key) => JwtRegisteredClaims.values.where((c) => c.name == key).firstOrNull;
}

DateTime? _extractNumericDate(dynamic entry) => switch (entry) {
  final int i => DateTime.fromMillisecondsSinceEpoch(i * 1000),
  JsonNumber(:final literal) => _extractNumericDate(num.parse(literal)),
  final String s => DateTime.tryParse(s),
  _ => null,
};

/// Header parameters and claims, besides [JwtRegisteredClaims], that the app can
/// explain.
enum JwtKnownField {
  alg('alg'),
  typ('typ'),
  kid('kid'),
  cty('cty'),
  x5t('x5t'),
  x5tS256('x5t#S256'),
  scope('scope'),
  azp('azp'),
  nonce('nonce'),
  atHash('at_hash'),
  cHash('c_hash'),
  fullName('name'),
  email('email'),
  roles('roles');

  const JwtKnownField(this.key);
  final String key;

  static JwtKnownField? fromKey(String key) => values.where((f) => f.key == key).firstOrNull;
}
