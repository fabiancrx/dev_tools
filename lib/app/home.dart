import "package:flutter/foundation.dart";
import "package:dash_tools/app/command_palette.dart";
import "package:dash_tools/app/reorder_screen.dart";
import "package:dash_tools/app/tray.dart";
import "package:dash_tools/common/app_theme.dart";
import "package:dash_tools/common/clipboard_recognizer.dart";
import "package:dash_tools/common/platform_keys.dart";
import "package:dash_tools/common/tool_order.dart";
import "package:dash_tools/l10n/l10n.dart";
import "package:dash_tools/tools/registry.dart";
import "package:dash_tools/widgets/adaptive_navigation.dart";
import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:flutter_svg/flutter_svg.dart";
import "package:yaru/widgets.dart";

class AdaptiveNavigationPane extends StatefulWidget {
  static Key navItemKey(String toolId) => Key('nav_item_$toolId');

  final ToolOrderNotifier toolOrder;
  final ClipboardRecognizer clipboardRecognizer;

  const AdaptiveNavigationPane({super.key, required this.toolOrder, required this.clipboardRecognizer});

  @override
  State<AdaptiveNavigationPane> createState() => _AdaptiveNavigationPaneState();
}

class _AdaptiveNavigationPaneState extends State<AdaptiveNavigationPane> {
  int selectedIndex = 0;
  bool _isMovingDown = true;
  bool _forceCollapsed = false;

  /// The tool opened from the clipboard and the text it was opened with.
  ({String toolId, String input})? _openedWith;

  @override
  void initState() {
    super.initState();
    HardwareKeyboard.instance.addHandler(_handleKey);
    if (isTraySupported) {
      TrayService.instance.lastActionStatus.addListener(_onTrayStatus);
    }
  }

  @override
  void dispose() {
    HardwareKeyboard.instance.removeHandler(_handleKey);
    if (isTraySupported) {
      TrayService.instance.lastActionStatus.removeListener(_onTrayStatus);
    }
    super.dispose();
  }

  void _onTrayStatus() {
    final msg = TrayService.instance.lastActionStatus.value;
    if (msg == null || !mounted) return;
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(SnackBar(content: Text(msg), duration: const Duration(seconds: 3)));
  }

  bool _handleKey(KeyEvent event) {
    if (event is! KeyDownEvent) return false;
    if (!PlatformKeys.isPrimaryModifierPressed(HardwareKeyboard.instance)) return false;
    final key = event.logicalKey;
    if (key == LogicalKeyboardKey.keyK || key == LogicalKeyboardKey.slash) {
      _showPalette();
      return true;
    }
    return false;
  }

  void _showPalette() {
    showDialog<void>(
      context: context,
      builder: (_) => CommandPalette(
        allTools: toolRegistry,
        hiddenIds: widget.toolOrder.hiddenIds,
        onSelect: (id) {
          Navigator.of(context).pop();
          _navigateTo(id);
        },
      ),
    );
  }

  Future<void> _navigateTo(String toolId, {String? input}) async {
    if (widget.toolOrder.isHidden(toolId)) {
      await widget.toolOrder.unhide(toolId);
    }
    if (!mounted) return;
    final idx = widget.toolOrder.visibleTools.indexWhere((t) => t.id == toolId);
    if (idx >= 0) {
      setState(() {
        selectedIndex = idx;
        _openedWith = input == null ? null : (toolId: toolId, input: input);
      });
    }
    if (widget.clipboardRecognizer.match?.id == toolId) {
      widget.clipboardRecognizer.clearMatch();
    }
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final normalWindowSize = width > 800 && width < 1200;
    final wideWindowSize = width > 1200;
    final itemStyle = _forceCollapsed
        ? YaruNavigationRailStyle.compact
        : normalWindowSize
        ? YaruNavigationRailStyle.labelled
        : wideWindowSize
        ? YaruNavigationRailStyle.labelledExtended
        : YaruNavigationRailStyle.compact;

    final paneWidth = itemStyle == YaruNavigationRailStyle.compact ? 70.0 : null;

    return ListenableBuilder(
      listenable: widget.toolOrder,
      builder: (context, _) {
        final tools = widget.toolOrder.visibleTools;
        final clampedIndex = selectedIndex.clamp(0, (tools.length - 1).clamp(0, double.maxFinite.toInt()));

        final navTransition = PageTransitionsTheme(
          builders: {
            TargetPlatform.linux: DirectionalSlideBuilder(down: _isMovingDown),
            TargetPlatform.macOS: DirectionalSlideBuilder(down: _isMovingDown),
            TargetPlatform.windows: DirectionalSlideBuilder(down: _isMovingDown),
          },
        );
        return YaruNavigationPageTheme(
          data: YaruNavigationPageThemeData(pageTransitions: navTransition),
          child: YaruNavigationPage(
            trailing: Padding(
              padding: const EdgeInsets.symmetric(vertical: 5),
              child: YaruNavigationRailItem(
                icon: const Icon(Icons.settings),
                label: Text(context.l10n.settings),
                width: paneWidth,
                style: itemStyle,
                onTap: () {
                  Navigator.of(
                    context,
                  ).push(MaterialPageRoute(builder: (_) => ReorderScreen(notifier: widget.toolOrder)));
                },
              ),
            ),
            leading: SizedBox(height: defaultTargetPlatform == TargetPlatform.macOS ? 44 : 0),
            length: tools.length,
            onSelected: (value) {
              final toolId = widget.toolOrder.visibleTools[value].id;
              setState(() {
                _isMovingDown = value > selectedIndex;
                selectedIndex = value;
                _openedWith = null;
              });
              if (widget.clipboardRecognizer.match?.id == toolId) {
                widget.clipboardRecognizer.clearMatch();
              }
            },
            initialIndex: clampedIndex,
            itemBuilder: (context, index, selected) {
              final item = YaruNavigationRailItem(
                key: AdaptiveNavigationPane.navItemKey(tools[index].id),
                tooltip: wideWindowSize
                    ? context.l10n.toolDescription(tools[index].id)
                    : context.l10n.toolName(tools[index].id),
                icon: Icon(tools[index].icon),
                label: Text(context.l10n.toolName(tools[index].id)),
                width: paneWidth,
                style: itemStyle,
              );
              return Column(
                children: [
                  if (startsCategory(tools, index))
                    _CategoryHeader(category: tools[index].category, style: itemStyle, isFirst: index == 0),
                  item,
                  if (index == tools.length - 1) const SizedBox(height: 8),
                ],
              );
            },
            pageBuilder: (context, index) => YaruDetailPage(
              appBar: YaruWindowTitleBar(
                leading: IconButton(
                  tooltip: _forceCollapsed ? context.l10n.sidebarExpand : context.l10n.sidebarCollapse,
                  icon: SvgPicture.asset(
                    _forceCollapsed
                        ? 'assets/icons/sidebar-right-svgrepo-com.svg'
                        : 'assets/icons/sidebar-left-svgrepo-com.svg',
                    width: 20,
                    height: 20,
                    colorFilter: ColorFilter.mode(
                      IconTheme.of(context).color ?? Theme.of(context).iconTheme.color ?? Colors.white,
                      BlendMode.srcIn,
                    ),
                  ),
                  onPressed: () => setState(() => _forceCollapsed = !_forceCollapsed),
                ),
                title: ConstrainedBox(
                  constraints: const BoxConstraints(maxHeight: 46, maxWidth: 420),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _ClipboardMatchButton(
                        recognizer: widget.clipboardRecognizer,
                        onNavigate: (id) => _navigateTo(id, input: widget.clipboardRecognizer.matchedText),
                        currentToolId: tools[index].id,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: PaletteSearchPrompt(
                          currentToolName: context.l10n.toolName(tools[index].id),
                          onTap: _showPalette,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              body: switch ((tools[index].openWith, _openedWith)) {
                (final openWith?, (:final toolId, :final input)) when toolId == tools[index].id => openWith(input),
                _ => tools[index].builder(context),
              },
            ),
          ),
        );
      },
    );
  }
}

/// Separates the categories in the sidebar: by name, or by a line when it is
/// collapsed to icons.
class _CategoryHeader extends StatelessWidget {
  const _CategoryHeader({required this.category, required this.style, required this.isFirst});

  final ToolCategory category;
  final YaruNavigationRailStyle style;
  final bool isFirst;

  @override
  Widget build(BuildContext context) {
    if (style == YaruNavigationRailStyle.compact) {
      return isFirst
          ? const SizedBox(height: 8)
          : const SizedBox(width: 38, child: Divider(height: 17));
    }
    final extended = style == YaruNavigationRailStyle.labelledExtended;
    return Container(
      // The same widths as the items'.
      width: extended ? 250 : 100,
      // Extended, the name lines up with the icons below it.
      padding: EdgeInsets.fromLTRB(extended ? 18 : 4, isFirst ? 12 : 20, extended ? 18 : 4, 6),
      child: Text(
        category.displayName(context.l10n),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        textAlign: extended ? TextAlign.start : TextAlign.center,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
          color: Theme.of(context).colorScheme.primary,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class _ClipboardMatchButton extends StatefulWidget {
  const _ClipboardMatchButton({
    required this.recognizer,
    required this.onNavigate,
    required this.currentToolId,
  });

  final ClipboardRecognizer recognizer;
  final void Function(String toolId) onNavigate;
  final String currentToolId;

  @override
  State<_ClipboardMatchButton> createState() => _ClipboardMatchButtonState();
}

class _ClipboardMatchButtonState extends State<_ClipboardMatchButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulse;

  @override
  void initState() {
    super.initState();
    _pulse = AnimationController(vsync: this, duration: const Duration(milliseconds: 1800));
    widget.recognizer.addListener(_onMatchChanged);
    _onMatchChanged();
  }

  @override
  void didUpdateWidget(_ClipboardMatchButton oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.currentToolId != widget.currentToolId) _onMatchChanged();
  }

  @override
  void dispose() {
    widget.recognizer.removeListener(_onMatchChanged);
    _pulse.dispose();
    super.dispose();
  }

  bool get _hasMatch =>
      widget.recognizer.match != null &&
      widget.recognizer.match!.id != widget.currentToolId;

  void _onMatchChanged() {
    if (_hasMatch) {
      if (!_pulse.isAnimating) _pulse.repeat(reverse: true);
    } else {
      _pulse.stop();
      _pulse.value = 0;
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.recognizer,
      builder: (context, _) {
        final match = widget.recognizer.match;
        final hasMatch = _hasMatch;
        final glowColor = Theme.of(context).colorScheme.primary;

        final tooltip = hasMatch
            ? [
                context.l10n.clipboardOpenIn(match!.name(context)),
                if (widget.recognizer.matchedExcerpt case final e?) '"$e"',
              ].join('\n')
            : context.l10n.clipboardNoMatch;

        return Tooltip(
          message: tooltip,
          child: AnimatedBuilder(
            animation: _pulse,
            builder: (context, child) => DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(6),
                boxShadow: hasMatch
                    ? [
                        BoxShadow(
                          color: glowColor.withValues(alpha: 0.15 + _pulse.value * 0.20),
                          blurRadius: 10,
                          spreadRadius: 0,
                        ),
                      ]
                    : const [],
              ),
              child: child,
            ),
            child: YaruOptionButton(
              onPressed: hasMatch ? () => widget.onNavigate(match!.id) : null,
              child: const Icon(Icons.bolt, size: 18),
            ),
          ),
        );
      },
    );
  }
}
