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

  /// Text put in the field by the app; null once the user has edited it.
  String? _prefilled = '';

  /// Marks [text] as put there by the app. Call before assigning it.
  String prefill(String text) => _prefilled = text;

  void save(String text) {
    if (text == _prefilled) return;
    _prefilled = null;
    ToolInputCache.save(toolId, text);
  }
}
