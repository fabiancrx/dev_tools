import 'dart:convert';

import 'package:dart_jsonwebtoken/dart_jsonwebtoken.dart';
import 'package:dash_tools/tools/json/json_formatter.dart';

/// Algorithms that can be signed and verified with a shared secret.
const hmacAlgorithms = ['HS256', 'HS384', 'HS512'];

/// Whether [token]'s signature matches [secret], or null when a shared secret
/// can't answer that (RS256, ES256, none…).
///
/// Only the signature is checked: an expired token can still be correctly
/// signed, and expiry is reported separately.
bool? verifyJwtSignature(String token, String secret, {bool isBase64Secret = false}) {
  if (!hmacAlgorithms.contains(JWT.decode(token).header?['alg'])) return null;
  try {
    JWT.verify(
      token,
      _hmacKey(secret, isBase64Secret),
      checkHeaderType: false,
      checkExpiresIn: false,
      checkNotBefore: false,
    );
    return true;
  } catch (_) {
    return false;
  }
}

/// Signs [payloadJson] under [headerJson], using the header's `alg`.
/// Throws [FormatException] on invalid JSON, an unsupported `alg` or a
/// malformed Base64 secret.
String signJwt(String headerJson, String payloadJson, String secret, {bool isBase64Secret = false}) {
  final header = jsonDecode(headerJson);
  if (header is! Map<String, dynamic>) throw const FormatException('Header must be a JSON object');
  final alg = header['alg'];
  if (!hmacAlgorithms.contains(alg)) {
    throw FormatException('Unsupported "alg": $alg. Use ${hmacAlgorithms.join(', ')}');
  }
  // As a string the payload is signed as written; given a map, the library
  // would overwrite `iat` with the current time.
  return JWT(
    formatJson(payloadJson, indent: null),
    header: header,
  ).sign(_hmacKey(secret, isBase64Secret), algorithm: JWTAlgorithm.fromName(alg as String));
}

SecretKey _hmacKey(String secret, bool isBase64) => isBase64
    // normalize() accepts URL-safe and unpadded input, which the library doesn't.
    ? SecretKey(base64.normalize(secret.trim()), isBase64Encoded: true)
    : SecretKey(secret);
