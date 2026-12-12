import 'package:shared_preferences/shared_preferences.dart';

class ToolInputCache {
  static Future<String?> load(String toolId) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('tool_input_$toolId');
  }

  static Future<void> save(String toolId, String value) async {
    final prefs = await SharedPreferences.getInstance();
    if (value.isEmpty) {
      await prefs.remove('tool_input_$toolId');
    } else {
      await prefs.setString('tool_input_$toolId', value);
    }
  }

  static Future<void> clearAll() async {
    final prefs = await SharedPreferences.getInstance();
    for (final key in prefs.getKeys().where((k) => k.startsWith('tool_input_')).toList()) {
      await prefs.remove(key);
    }
  }

  /// Deletes the HMAC key, which older versions saved in plain text.
  static Future<void> deleteSavedSecrets() => save('hash_generator_hmac', '');
}

/// Saves one input field to [ToolInputCache], but only once the user has
/// edited it.
///
/// Text controllers also notify on focus and selection changes, so a listener
/// firing doesn't mean the text was edited. Without this check a pre-filled
/// sample gets cached and then shows up even with `sampleOnFirstOpen` off.
class CachedInput {
  CachedInput(this.toolId);

  final String toolId;

  /// The text last pre-filled or saved. Saving only on a change also keeps
  /// [ToolInputCache.clearAll] from being undone when an open field is focused.
  String _last = '';

  /// Marks [text] as put there by the app. Call before assigning it.
  String prefill(String text) => _last = text;

  void save(String text) {
    if (text == _last) return;
    _last = text;
    ToolInputCache.save(toolId, text);
  }
}
