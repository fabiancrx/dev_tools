import 'dart:convert';

import 'package:dart_jsonwebtoken/dart_jsonwebtoken.dart';
import 'package:dash_tools/tools/json/json_screen_controller.dart';
import 'package:dash_tools/tools/json_yaml/json_yaml_converter.dart';
import 'package:dash_tools/tools/jwt/jwt.dart';
import 'package:dash_tools/tools/jwt/jwt_controller.dart';
import 'package:dash_tools/tools/quick_transforms.dart';
import 'package:flutter_test/flutter_test.dart';

// IDs and amounts are data: a developer tool that rounds them silently hands
// back a different document. Dart's int is 64-bit and double has ~17 digits, so
// anything that decodes and re-encodes these would change them.
const _id = '123456789012345678901234567890';
const _amount = '0.12345678901234567890123';

String _segment(String text) => base64Url.encode(utf8.encode(text)).replaceAll('=', '');
String _token(String payload) => '${_segment('{"alg":"HS256","kid":$_id}')}.${_segment(payload)}.c2ln';

void main() {
  group('JSON to YAML', () {
    test('keeps numbers exactly', () {
      expect(convertJsonToYaml('{"id":$_id,"list":[$_amount],"n":-1.50}'), 'id: $_id\nlist:\n  - $_amount\nn: -1.50');
    });

    // YAML 1.1 parsers such as PyYAML read `1e2` as a string.
    test('writes exponents in the form every YAML parser reads as a number', () {
      expect(convertJsonToYaml('{"a":1e2,"b":1.5E300,"c":2e-3}'), 'a: 1.0e+2\nb: 1.5e+300\nc: 2.0e-3');
    });

    test('still quotes strings that look like numbers', () {
      expect(convertJsonToYaml('{"a":"$_id"}'), 'a: "$_id"');
    });
  });

  group('YAML to JSON', () {
    test('keeps numbers exactly, in values and keys', () {
      expect(
        convertYamlToJson('id: $_id # comment\nlist: [$_amount, 1.50]\n$_id: x', indent: null),
        '{"id":$_id,"list":[$_amount,1.50],"$_id":"x"}',
      );
    });

    test('converts numbers JSON cannot write as they are', () {
      expect(convertYamlToJson('[0x10, +5, .5, 0o17]', indent: null), '[16,5,0.5,15]');
    });

    test('keeps non-numbers and aliases', () {
      expect(
        convertYamlToJson('a: &x "12"\nb: *x\nc: true\nd: ~\ne: []\nf: {}', indent: null),
        '{"a":"12","b":"12","c":true,"d":null,"e":[],"f":{}}',
      );
    });

    test('rejects values JSON has no number for', () {
      expect(() => convertYamlToJson('a: .inf'), throwsA(anything));
    });
  });

  group('JSONPath', () {
    final controller = JsonPageController()..changeMode(JsonMode.minify);

    test('returns numbers exactly', () {
      expect(controller.queryJson('{"a":{"id":$_id,"n":[$_amount]}}', r'$.a'), '{"id":$_id,"n":[$_amount]}');
    });

    test('filters still compare numbers', () {
      expect(controller.queryJson('[{"id":$_id},{"id":1}]', r'$[?(@.id > 5)]'), '{"id":$_id}');
    });

    test('finds keys that need escaping', () {
      expect(controller.queryJson('{"a/b~c":{"é\\n":$_id}}', r"$['a/b~c']"), '{"é\\n":$_id}');
    });
  });

  group('JWT', () {
    late JwtController controller;
    setUp(() => controller = JwtController()..setToken(_token('{"id":$_id,"iat":1516239022}')));
    tearDown(() => controller.dispose());

    test('decoded view keeps numbers exactly', () {
      expect(controller.decodedPayloadJson, '{\n  "id": $_id,\n  "iat": 1516239022\n}');
      expect(controller.decodedHeaderJson, contains(_id));
    });

    test('editing a token keeps numbers exactly', () {
      controller.editInEncoder();
      expect(controller.payloadJson, contains(_id));
      expect(controller.headerJson, contains(_id));
      controller.setAlgorithm('HS512');
      expect(controller.headerJson, allOf(contains(_id), contains('"HS512"')));
    });

    // The signing input is built here rather than by the library, so check it
    // against the library's own token.
    test('signs ordinary tokens exactly like the library', () {
      const payload = '{"sub":"1","iat":1516239022}';
      for (final alg in hmacAlgorithms) {
        final header = {'alg': alg, 'typ': 'JWT', 'kid': 'é'};
        for (final isBase64 in [false, true]) {
          final expected = JWT(
            payload,
            header: header,
          ).sign(SecretKey('c2VjcmV0', isBase64Encoded: isBase64), algorithm: JWTAlgorithm.fromName(alg));
          expect(signJwt(jsonEncode(header), payload, 'c2VjcmV0', isBase64Secret: isBase64), expected);
        }
      }
    });

    test('a token with large numbers verifies', () {
      final token = signJwt('{"alg":"HS256","kid":$_id}', '{"id":$_id}', 'secret');
      expect(verifyJwtSignature(token, 'secret'), isTrue);
      expect(verifyJwtSignature(token, 'other'), isFalse);
    });

    test('signing keeps header and payload numbers exactly', () {
      controller.editInEncoder();
      controller.setSecret('secret');
      final parts = controller.encodedResult.split('.');
      for (final part in parts.take(2)) {
        expect(utf8.decode(base64Url.decode(base64Url.normalize(part))), contains(_id));
      }
    });
  });

  test('tray JWT decode keeps numbers exactly', () {
    expect(jwtQuick(_token('{"id":$_id}')), contains(_id));
  });
}
