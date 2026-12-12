import 'package:dash_tools/tools/registry.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _kOrderKey = 'tool_order_v1';
const _kHiddenKey = 'tool_hidden_v1';

/// Puts tools of the same category together. Categories go in the order their
/// first tool appears in, and tools keep their order within one.
List<ToolDescriptor> groupByCategory(List<ToolDescriptor> tools) {
  final groups = <ToolCategory, List<ToolDescriptor>>{};
  for (final tool in tools) {
    groups.putIfAbsent(tool.category, () => []).add(tool);
  }
  return [for (final group in groups.values) ...group];
}

/// Whether a category starts at [index] of grouped [tools].
bool startsCategory(List<ToolDescriptor> tools, int index) =>
    index == 0 || tools[index].category != tools[index - 1].category;

class ToolOrderNotifier extends ChangeNotifier {
  ToolOrderNotifier._();

  static Future<ToolOrderNotifier> load() async {
    final notifier = ToolOrderNotifier._();
    await notifier._init();
    return notifier;
  }

  /// Always grouped by category; see [groupByCategory].
  late List<ToolDescriptor> _tools;
  Set<String> _hiddenIds = {};

  List<ToolDescriptor> get tools => _tools;
  Set<String> get hiddenIds => _hiddenIds;

  List<ToolDescriptor> get visibleTools => _tools.where((t) => !_hiddenIds.contains(t.id)).toList();

  bool isHidden(String id) => _hiddenIds.contains(id);

  Future<void> _init() async {
    final prefs = await SharedPreferences.getInstance();

    final saved = prefs.getStringList(_kOrderKey);
    if (saved == null || saved.isEmpty) {
      _tools = groupByCategory(toolRegistry);
    } else {
      final byId = {for (final t in toolRegistry) t.id: t};
      final ordered = saved.map((id) => byId[id]).nonNulls.toList();
      final seen = ordered.map((t) => t.id).toSet();
      final unseen = toolRegistry.where((t) => !seen.contains(t.id));
      _tools = groupByCategory([...ordered, ...unseen]);
    }

    _hiddenIds = (prefs.getStringList(_kHiddenKey) ?? []).toSet();
  }

  /// Moves a tool. It stays with its category, so dropping it inside another
  /// one puts it back at the near end of its own.
  Future<void> reorder(int oldIndex, int newIndex) async {
    final item = _tools.removeAt(oldIndex);
    _tools.insert(newIndex, item);
    _tools = groupByCategory(_tools);
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_kOrderKey, _tools.map((t) => t.id).toList());
  }

  Future<void> toggleHidden(String id) async {
    if (_hiddenIds.contains(id)) {
      _hiddenIds.remove(id);
    } else {
      _hiddenIds.add(id);
    }
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_kHiddenKey, _hiddenIds.toList());
  }

  Future<void> unhide(String id) async {
    if (!_hiddenIds.remove(id)) return;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_kHiddenKey, _hiddenIds.toList());
  }
}
