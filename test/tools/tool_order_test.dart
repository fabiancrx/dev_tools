import 'package:dash_tools/common/tool_order.dart';
import 'package:dash_tools/tools/registry.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

// The sidebar puts a header where the category changes, so a category split in
// two would show its header twice.
void expectGrouped(List<ToolDescriptor> tools) {
  final headers = [
    for (var i = 0; i < tools.length; i++)
      if (startsCategory(tools, i)) tools[i].category,
  ];
  expect(headers.toSet().length, headers.length, reason: '$headers');
  expect(tools.map((t) => t.id).toSet(), toolRegistry.map((t) => t.id).toSet());
}

void main() {
  Future<ToolOrderNotifier> load([List<String>? order]) {
    SharedPreferences.setMockInitialValues({'tool_order_v1': ?order});
    return ToolOrderNotifier.load();
  }

  List<String> idsOf(ToolOrderNotifier n, ToolCategory category) => [
    for (final t in n.tools)
      if (t.category == category) t.id,
  ];

  test('tools are grouped by default', () async => expectGrouped((await load()).tools));

  test('an order saved before grouping keeps its order within categories', () async {
    final notifier = await load(['xml_formatter', 'url_encoder', 'json_formatter', 'base64_text']);
    expectGrouped(notifier.tools);
    expect(notifier.tools.first.category, ToolCategory.formatters);
    expect(idsOf(notifier, ToolCategory.formatters).take(2), ['xml_formatter', 'json_formatter']);
    expect(idsOf(notifier, ToolCategory.encoders).take(2), ['url_encoder', 'base64_text']);
  });

  test('a tool dropped in another category returns to its own', () async {
    final notifier = await load();
    final encoders = idsOf(notifier, ToolCategory.encoders);
    final target = notifier.tools.indexWhere((t) => t.category == ToolCategory.generators) + 1;
    await notifier.reorder(0, target);
    expectGrouped(notifier.tools);
    expect(idsOf(notifier, ToolCategory.encoders), [...encoders.skip(1), encoders.first]);
  });

  test('moving a tool to the top moves its category there, and that is saved', () async {
    final notifier = await load();
    await notifier.reorder(notifier.tools.indexWhere((t) => t.id == 'mac_address'), 0);
    expect(notifier.tools.first.id, 'mac_address');
    expectGrouped(notifier.tools);
    expect((await ToolOrderNotifier.load()).tools.map((t) => t.id), notifier.tools.map((t) => t.id));
  });

  // Collapsed, the sidebar shows nothing but icons.
  test('every tool has its own icon', () {
    final icons = toolRegistry.map((t) => t.icon).toList();
    expect(icons.toSet().length, icons.length);
  });
}
