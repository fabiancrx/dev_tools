import 'package:code_forge/code_forge.dart';
import 'package:dash_tools/common/app_settings.dart';
import 'package:dash_tools/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Minimal widget test harness: MaterialApp + localizations.
Widget testApp(Widget child) {
  return MaterialApp(
    localizationsDelegates: const [
      AppLocalizations.delegate,
      GlobalMaterialLocalizations.delegate,
      GlobalWidgetsLocalizations.delegate,
      GlobalCupertinoLocalizations.delegate,
    ],
    supportedLocales: AppLocalizations.supportedLocales,
    home: Scaffold(body: child),
  );
}

/// Initializes the Rust bridge for code_forge. Call once per test suite via
/// setUpAll. Safe to call multiple times — subsequent calls are no-ops.
Future<void> initRustLib() => RustLib.init();

bool? _rustLibLoaded;

/// Tries to initialize the Rust bridge, caching the result.
/// Returns true if the native library loaded successfully, false otherwise.
/// Use this in setUpAll when the test environment may not have the .so built.
Future<bool> ensureRustLib() async {
  if (_rustLibLoaded != null) return _rustLibLoaded!;
  try {
    await RustLib.init();
    _rustLibLoaded = true;
  } catch (_) {
    _rustLibLoaded = false;
  }
  return _rustLibLoaded!;
}

/// A [testWidgets] wrapper for screens that depend on code_forge's native
/// Rust library. When the library is unavailable (e.g. in a pure-Dart CI
/// environment without a compiled .so), the test is skipped rather than
/// failed. Coverage of these screens is left to integration tests, which run
/// against the fully-built app where the library is always present.
///
/// Call [ensureRustLib] once in [setUpAll] before using this.
void codeForgeTest(String description, WidgetTesterCallback callback) {
  testWidgets(description, (tester) async {
    if (_rustLibLoaded != true) {
      markTestSkipped(
        'Skipped: code_forge native library not available — '
        'coverage left to integration tests against the built app.',
      );
      return;
    }
    await callback(tester);
  });
}

/// Resets shared state before each widget test.
Future<void> setUpTestEnv() async {
  SharedPreferences.setMockInitialValues({});
  await AppSettings.init();
}

/// Pumps until [finder] matches, letting work in other isolates finish: a test's
/// fake clock doesn't wait for that.
Future<void> pumpUntilFound(WidgetTester tester, Finder finder) async {
  for (var i = 0; i < 200 && finder.evaluate().isEmpty; i++) {
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 10)));
    await tester.pump();
  }
  expect(finder, findsWidgets);
}

/// Sets the test view to a desktop-sized window to prevent layout overflows
/// in screens with wide action bars. Call at the start of each testWidgets.
void setUpView(WidgetTester tester) {
  tester.view.physicalSize = const Size(1280, 900);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);
}
