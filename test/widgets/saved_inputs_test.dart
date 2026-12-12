import 'package:dash_tools/common/tool_input_cache.dart';
import 'package:dash_tools/tools/hash_generator/hash_generator_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../helpers/test_app.dart';

// Saved inputs are plain text on disk. Secrets must not be written there.

void main() {
  setUp(setUpTestEnv);

  testWidgets('the HMAC key is never written to disk', (tester) async {
    setUpView(tester);
    await tester.pumpWidget(testApp(const HashGeneratorScreen()));
    await tester.pump();
    await tester.enterText(find.widgetWithText(TextField, 'HMAC key (optional)'), 'top-secret');
    await tester.pump(const Duration(seconds: 1));

    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getKeys().map(prefs.get), isNot(contains('top-secret')));
  });

  test('an HMAC key saved by an older version is deleted, other inputs are kept', () async {
    await ToolInputCache.save('hash_generator_hmac', 'top-secret');
    await ToolInputCache.save('hash_generator_input', 'hello');

    await ToolInputCache.deleteSavedSecrets();

    expect(await ToolInputCache.load('hash_generator_hmac'), isNull);
    expect(await ToolInputCache.load('hash_generator_input'), 'hello');
  });
}
