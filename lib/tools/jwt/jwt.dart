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
  final header = decodeJsonExact(headerJson);
  if (header is! Map<String, dynamic>) throw const FormatException('Header must be a JSON object');
  final alg = header['alg'];
  if (!hmacAlgorithms.contains(alg)) {
    throw FormatException('Unsupported "alg": $alg. Use ${hmacAlgorithms.join(', ')}');
  }
  header.putIfAbsent('typ', () => 'JWT');
  // JWT.sign would round large header numbers and overwrite `iat` with the
  // current time, so only the signature comes from the library.
  final body =
      '${_encodePart(utf8.encode(encodeJsonExact(header, indent: null)))}'
      '.${_encodePart(utf8.encode(formatJson(payloadJson, indent: null)))}';
  final signature = JWTAlgorithm.fromName(alg as String).sign(_hmacKey(secret, isBase64Secret), utf8.encode(body));
  return '$body.${_encodePart(signature)}';
}

/// The JSON text of part [index] of [token]: 0 is the header, 1 the payload.
/// Unlike [JWT.decode]'s maps, it has numbers as they are in the token.
String decodeJwtPart(String token, int index) =>
    formatJson(utf8.decode(base64Url.decode(base64Url.normalize(token.split('.')[index]))));

String _encodePart(List<int> bytes) => base64Url.encode(bytes).replaceAll('=', '');

SecretKey _hmacKey(String secret, bool isBase64) => isBase64
    // normalize() accepts URL-safe and unpadded input, which the library doesn't.
    ? SecretKey(base64.normalize(secret.trim()), isBase64Encoded: true)
    : SecretKey(secret);
