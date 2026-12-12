import 'package:dash_tools/tools/clipboard_service.dart';
import 'package:dash_tools/tools/registry.dart';
import 'package:flutter/foundation.dart';

class ClipboardRecognizer extends ChangeNotifier {
  static const _dismissCooldown = Duration(seconds: 30);

  ToolDescriptor? _match;
  String? _lastChecked;
  DateTime? _dismissedAt;

  ToolDescriptor? get match => _match;

  /// The full clipboard text that produced the current [match].
  String? get matchedText => _match == null ? null : _lastChecked?.trim();

  /// The clipboard text that produced the current [match], truncated to 60 chars.
  String? get matchedExcerpt {
    final t = _lastChecked;
    if (t == null || _match == null) return null;
    final trimmed = t.trim().replaceAll(RegExp(r'\s+'), ' ');
    return trimmed.length <= 60 ? trimmed : '${trimmed.substring(0, 57)}…';
  }

  /// Returns the best-matching descriptor for [text], or null if none apply.
  /// Pure-function, used by both [check] and the quick-transform tray action.
  static ToolDescriptor? detectBest(String text) {
    ToolDescriptor? best;
    double bestConfidence = 0.0;
    for (final tool in toolRegistry) {
      final detector = tool.detector;
      if (detector == null) continue;
      final c = detector.confidence(text);
      if (c > bestConfidence) {
        best = tool;
        bestConfidence = c;
      }
    }
    return best;
  }

  Future<void> check() async {
    final text = await getClipboardContent();
    if (text == null || text.trim().isEmpty || text == _lastChecked) return;
    if (_dismissedAt != null && DateTime.now().difference(_dismissedAt!) < _dismissCooldown) {
      return;
    }
    _lastChecked = text;

    final best = detectBest(text);
    if (best?.id != _match?.id) {
      _match = best;
      notifyListeners();
    }
  }

  void dismiss() {
    _match = null;
    _dismissedAt = DateTime.now();
    notifyListeners();
  }

  /// Clears the current match without starting the dismiss cooldown.
  /// Use when the user acted on the suggestion (opened the tool) or the
  /// banner closed for a non-intentional reason (timeout, programmatic removal).
  void clearMatch() {
    if (_match == null) return;
    _match = null;
    notifyListeners();
  }
}
