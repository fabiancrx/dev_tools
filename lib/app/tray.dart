import 'dart:async';
import 'dart:io' show Platform, exit;

import 'package:dash_tools/common/clipboard_recognizer.dart';
import 'package:dash_tools/common/platform_keys.dart';
import 'package:dash_tools/l10n/l10n.dart';
import 'package:dash_tools/tools/clipboard_service.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:hotkey_manager/hotkey_manager.dart';
import 'package:tray_manager/tray_manager.dart';
import 'package:window_manager/window_manager.dart';

/// Background services that turn the app from "menu I open" into "app I summon":
/// system tray icon, global hotkey, and Quick Transform clipboard action.
///
/// Initialized once in main(); guarded by platform check (desktop only).
class TrayService with TrayListener {
  TrayService._();
  static final instance = TrayService._();

  bool _initialized = false;

  /// Emits a one-line status whenever Quick Transform runs. The UI may show
  /// it as a SnackBar; if the window is hidden, the value is just dropped.
  final ValueNotifier<String?> lastActionStatus = ValueNotifier(null);

  static const _kIconPath = 'assets/icons/tray_icon.png';

  Future<void> init() async {
    if (_initialized) return;
    _initialized = true;

    try {
      await trayManager.setIcon(_kIconPath);
      try {
        await trayManager.setToolTip('Dash Tools');
      } catch (e) {
        debugPrint('TrayService: setToolTip unsupported (likely Linux/Wayland): $e');
      }
      await _refreshMenu();
      trayManager.addListener(this);
    } catch (e, st) {
      debugPrint('TrayService: tray init failed: $e\n$st');
    }

    if (!isGlobalHotkeySupported) return;
    try {
      await hotKeyManager.unregisterAll();
      await hotKeyManager.register(ToggleWindowHotKey(), keyDownHandler: (_) => _toggleWindow());
    } catch (e, st) {
      debugPrint('TrayService: hotkey init failed: $e\n$st');
    }
  }

  Future<void> dispose() async {
    if (!_initialized) return;
    trayManager.removeListener(this);
    await trayManager.destroy();
    await hotKeyManager.unregisterAll();
    lastActionStatus.dispose();
  }

  Future<void> _refreshMenu() async {
    final l10n = systemL10n;
    await trayManager.setContextMenu(
      Menu(
        items: [
          MenuItem(
            key: 'show',
            label: isGlobalHotkeySupported ? '${l10n.trayShow}  (${PlatformKeys.toggleWindow})' : l10n.trayShow,
          ),
          MenuItem(key: 'transform', label: l10n.trayTransform),
          MenuItem.separator(),
          MenuItem(key: 'quit', label: l10n.trayQuit),
        ],
      ),
    );
  }

  Future<void> _toggleWindow() async {
    try {
      final visible = await windowManager.isVisible();
      if (visible) {
        await windowManager.hide();
      } else {
        await windowManager.show();
        await windowManager.focus();
      }
    } catch (e) {
      debugPrint('TrayService: _toggleWindow failed: $e');
    }
  }

  /// Reads the clipboard, picks the best tool, runs its [quickTransform],
  /// and writes the result back. Reports the outcome via [lastActionStatus].
  Future<void> transformClipboard() async {
    final l10n = systemL10n;
    try {
      final text = await getClipboardContent();
      if (text == null || text.trim().isEmpty) {
        lastActionStatus.value = l10n.trayClipboardEmpty;
        return;
      }
      final best = ClipboardRecognizer.detectBest(text);
      if (best == null) {
        lastActionStatus.value = l10n.trayNoMatch;
        return;
      }
      final transform = best.quickTransform;
      if (transform == null) {
        lastActionStatus.value = l10n.trayNoTransform(l10n.toolName(best.id));
        return;
      }
      final result = transform(text);
      if (result == null) {
        lastActionStatus.value = l10n.trayCouldNotProcess(l10n.toolName(best.id));
        return;
      }
      await pasteContentToClipboard(result);
      lastActionStatus.value = l10n.trayTransformed(l10n.toolName(best.id));
    } catch (e) {
      debugPrint('TrayService: transformClipboard failed: $e');
      lastActionStatus.value = l10n.trayFailed;
    }
  }

  @override
  void onTrayIconMouseDown() {
    _toggleWindow();
  }

  @override
  void onTrayIconRightMouseDown() {
    trayManager.popUpContextMenu();
  }

  @override
  void onTrayMenuItemClick(MenuItem menuItem) {
    switch (menuItem.key) {
      case 'show':
        windowManager.show();
        windowManager.focus();
      case 'transform':
        transformClipboard();
      case 'quit':
        exit(0);
    }
  }
}

/// Alt+Shift+Space.
class ToggleWindowHotKey extends HotKey {
  ToggleWindowHotKey() : super(key: PhysicalKeyboardKey.space, modifiers: [HotKeyModifier.alt, HotKeyModifier.shift]);

  // On Linux the plugin looks up the keypad's Space, which can't be bound.
  // It sends this map last, so a key code in here wins. 0x20 is GDK's Space.
  @override
  Map<String, dynamic> toJson() => {
    ...super.toJson(),
    if (defaultTargetPlatform == TargetPlatform.linux) 'keyCode': 0x20,
  };
}

/// Whether a global hotkey can work. The plugin needs X11, and reports success
/// on Wayland even though nothing was registered.
bool get isGlobalHotkeySupported =>
    isTraySupported && !(defaultTargetPlatform == TargetPlatform.linux && usesWayland(Platform.environment));

/// Whether GTK runs on Wayland given [environment]. It prefers Wayland when
/// there is one, unless `GDK_BACKEND` says otherwise.
bool usesWayland(Map<String, String> environment) =>
    (environment['WAYLAND_DISPLAY'] ?? '').isNotEmpty && !(environment['GDK_BACKEND'] ?? '').startsWith('x11');

bool get isTraySupported =>
    !kIsWeb &&
    (defaultTargetPlatform == TargetPlatform.linux ||
        defaultTargetPlatform == TargetPlatform.macOS ||
        defaultTargetPlatform == TargetPlatform.windows);
