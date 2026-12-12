import 'package:dash_tools/app/tray.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hotkey_manager/hotkey_manager.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  // Left to itself the plugin sends the keypad's Space (65408), which X11
  // refuses to bind, so the shortcut silently did nothing.
  test('the Linux plugin is asked for the normal Space key', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.linux;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    final calls = <MethodCall>[];
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockMethodCallHandler(
      const MethodChannel('dev.leanflutter.plugins/hotkey_manager'),
      (call) async {
        calls.add(call);
        return true;
      },
    );

    await hotKeyManager.register(ToggleWindowHotKey());

    final args = calls.singleWhere((c) => c.method == 'register').arguments as Map;
    expect(args['keyCode'], 0x20);
    expect(args['modifiers'], ['alt', 'shift']);
  });

  test('Wayland is detected the way GTK picks its backend', () {
    expect(usesWayland({'WAYLAND_DISPLAY': 'wayland-1', 'DISPLAY': ':0'}), isTrue);
    expect(usesWayland({'DISPLAY': ':0'}), isFalse);
    expect(usesWayland({'WAYLAND_DISPLAY': 'wayland-1', 'GDK_BACKEND': 'x11'}), isFalse);
  });
}
