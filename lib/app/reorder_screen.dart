import 'package:flutter/foundation.dart';
import 'package:dash_tools/app/tray.dart';
import 'package:dash_tools/common/app_settings.dart';
import 'package:dash_tools/common/editor_themes.dart';
import 'package:dash_tools/common/platform_keys.dart';
import 'package:dash_tools/common/tool_order.dart';
import 'package:dash_tools/widgets/adaptive_navigation.dart';
import 'package:dash_tools/widgets/app_logo.dart';
import 'package:flutter/material.dart';
import 'package:yaru/yaru.dart';

class ReorderScreen extends StatelessWidget {
  final ToolOrderNotifier notifier;

  const ReorderScreen({super.key, required this.notifier});

  @override
  Widget build(BuildContext context) {
    return YaruDetailPage(
      heroTag: null,
      appBar: YaruWindowTitleBar(
        leading: defaultTargetPlatform == TargetPlatform.macOS
            ? const SizedBox(width: 72)
            : BackButton(onPressed: () => Navigator.of(context).pop()),
        actions: [
          if (defaultTargetPlatform == TargetPlatform.macOS)
            IconButton(
              icon: const Icon(Icons.arrow_back),
              tooltip: 'Back',
              onPressed: () => Navigator.of(context).pop(),
            ),
        ],
        title: const Text('Settings'),
      ),
      body: ListView(
        children: [
          _SectionHeader('Appearance'),
          _AppearanceSection(),
          const Divider(height: 1),
          _SectionHeader('Tools'),
          ListTile(
            leading: const Icon(Icons.reorder),
            title: const Text('Customize tools'),
            subtitle: const Text('Show, hide and reorder sidebar tools'),
            trailing: const Icon(Icons.arrow_forward_ios, size: 14),
            onTap: () => _showToolsDialog(context, notifier),
          ),
          const Divider(height: 1),
          _SectionHeader('Behavior'),
          ListenableBuilder(
            listenable: AppSettings.instance,
            builder: (context, _) => SwitchListTile(
              secondary: const Icon(Icons.bolt_outlined),
              title: const Text('Process as you type'),
              subtitle: const Text('Disable for expensive tools to use Run button instead'),
              value: AppSettings.instance.autoRun,
              onChanged: AppSettings.instance.setAutoRun,
            ),
          ),
          ListenableBuilder(
            listenable: AppSettings.instance,
            builder: (context, _) => SwitchListTile(
              secondary: const Icon(Icons.wrap_text),
              title: const Text('Wrap output'),
              subtitle: const Text('Wrap long lines in output fields'),
              value: AppSettings.instance.outputWrap,
              onChanged: AppSettings.instance.setOutputWrap,
            ),
          ),
          ListenableBuilder(
            listenable: AppSettings.instance,
            builder: (context, _) => SwitchListTile(
              secondary: const Icon(Icons.article_outlined),
              title: const Text('Sample input on first open'),
              subtitle: const Text('Pre-fill tools with an example when opened for the first time'),
              value: AppSettings.instance.sampleOnFirstOpen,
              onChanged: AppSettings.instance.setSampleOnFirstOpen,
            ),
          ),
          const Divider(height: 1),
          _SectionHeader('Keyboard'),
          const _ShortcutsSection(),
          const Divider(height: 1),
          _SectionHeader('About'),
          ListTile(
            leading: const Icon(Icons.info_outline),
            title: const Text('Licenses'),
            onTap: () => showLicensePage(
              context: context,
              applicationIcon: const Padding(
                padding: EdgeInsets.all(8.0),
                child: AppLogo(),
              ),
              applicationVersion: '0.0.2+2',
            ),
          ),
        ],
      ),
    );
  }

  static void _showToolsDialog(BuildContext context, ToolOrderNotifier notifier) {
    showDialog<void>(
      context: context,
      builder: (_) => _ToolsDialog(notifier: notifier),
    );
  }
}

// ── Tools dialog ──────────────────────────────────────────────────────────────

class _ToolsDialog extends StatelessWidget {
  final ToolOrderNotifier notifier;
  const _ToolsDialog({required this.notifier});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Dialog(
      child: SizedBox(
        width: 380,
        height: 520,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 12, 12),
              child: Row(
                children: [
                  Expanded(
                    child: Text('Tools', style: Theme.of(context).textTheme.titleMedium),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
            ),
            const Divider(height: 1),
            Expanded(
              child: ListenableBuilder(
                listenable: notifier,
                builder: (context, _) {
                  final tools = notifier.tools;
                  return ReorderableListView.builder(
                    buildDefaultDragHandles: false,
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    itemCount: tools.length,
                    onReorderItem: notifier.reorder,
                    itemBuilder: (context, index) {
                      final tool = tools[index];
                      final visible = !notifier.isHidden(tool.id);
                      return ListTile(
                        key: ValueKey(tool.id),
                        dense: true,
                        leading: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              visible ? Icons.check_box_rounded : Icons.check_box_outline_blank_rounded,
                              color: visible ? scheme.primary : scheme.onSurfaceVariant,
                            ),
                            const SizedBox(width: 10),
                            Icon(tool.icon, color: visible ? null : scheme.onSurfaceVariant),
                          ],
                        ),
                        title: Text(tool.name(context)),
                        onTap: () => notifier.toggleHidden(tool.id),
                        trailing: ReorderableDragStartListener(
                          index: index,
                          child: Icon(Icons.drag_handle, color: scheme.onSurfaceVariant),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Appearance (compact + accent) ─────────────────────────────────────────────

class _AppearanceSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: AppSettings.instance,
      builder: (context, _) {
        final selectedName = AppSettings.instance.accentVariant;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SwitchListTile(
              secondary: const Icon(Icons.compress_outlined),
              title: const Text('Compact mode'),
              subtitle: const Text('Reduce spacing and density'),
              value: AppSettings.instance.compactMode,
              onChanged: AppSettings.instance.setCompactMode,
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.only(top: 2),
                    child: Icon(Icons.palette_outlined, size: 24),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Accent color', style: Theme.of(context).textTheme.bodyMedium),
                        const SizedBox(height: 10),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            _AccentSwatch(
                              label: 'System (follow OS)',
                              selected: selectedName == null,
                              isSystem: true,
                              onTap: () => AppSettings.instance.setAccentVariant(null),
                            ),
                            for (final v in YaruVariant.accents)
                              _AccentSwatch(
                                label: _variantLabel(v.name),
                                color: v.color,
                                selected: selectedName == v.name,
                                onTap: () => AppSettings.instance.setAccentVariant(v.name),
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            ListTile(
              leading: const Icon(Icons.code),
              title: const Text('Code editor theme'),
              subtitle: const Text('Syntax highlighting theme for code editors'),
              trailing: DropdownButton<String?>(
                value: AppSettings.instance.codeEditorTheme,
                onChanged: AppSettings.instance.setCodeEditorTheme,
                items: [
                  const DropdownMenuItem<String?>(
                    value: null,
                    child: Text('Follow system'),
                  ),
                  for (final t in kEditorThemes)
                    DropdownMenuItem<String?>(
                      value: t.id,
                      child: Text(t.label),
                    ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }

  static String _variantLabel(String name) {
    final spaced = name.replaceAllMapped(RegExp(r'[A-Z]'), (m) => ' ${m.group(0)!}');
    return spaced.split(' ').where((s) => s.isNotEmpty).map((s) => s[0].toUpperCase() + s.substring(1)).join(' ');
  }
}

class _AccentSwatch extends StatelessWidget {
  final String label;
  final Color? color;
  final bool selected;
  final bool isSystem;
  final VoidCallback onTap;

  const _AccentSwatch({
    required this.label,
    this.color,
    required this.selected,
    this.isSystem = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Tooltip(
      message: label,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          width: 28,
          height: 28,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isSystem ? null : color,
            gradient: isSystem
                ? const SweepGradient(colors: [
                    Colors.red,
                    Colors.orange,
                    Colors.yellow,
                    Colors.green,
                    Colors.blue,
                    Colors.purple,
                    Colors.red,
                  ])
                : null,
            border: Border.all(
              width: selected ? 2.5 : 1,
              color: selected ? scheme.onSurface : scheme.outline.withValues(alpha: 0.2),
            ),
          ),
          alignment: Alignment.center,
          child: selected ? const Icon(Icons.check, size: 14, color: Colors.white) : null,
        ),
      ),
    );
  }
}

// ── Shortcuts section ─────────────────────────────────────────────────────────

class _ShortcutsSection extends StatelessWidget {
  const _ShortcutsSection();

  @override
  Widget build(BuildContext context) {
    return ExpansionTile(
      leading: const Icon(Icons.keyboard_outlined),
      title: const Text('Keyboard Shortcuts'),
      children: [
        _row(context, 'Open palette', [PlatformKeys.palette, PlatformKeys.paletteAlt]),
        _row(context, 'Run tool', [PlatformKeys.run]),
        if (isTraySupported) _row(context, 'Toggle window (global)', [PlatformKeys.toggleWindow]),
        const SizedBox(height: 8),
      ],
    );
  }

  Widget _row(BuildContext context, String label, List<String> shortcuts) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(72, 6, 16, 6),
      child: Row(
        children: [
          Expanded(child: Text(label, style: Theme.of(context).textTheme.bodyMedium)),
          for (int i = 0; i < shortcuts.length; i++) ...[
            if (i > 0) const SizedBox(width: 4),
            ShortcutChip(label: shortcuts[i]),
          ],
        ],
      ),
    );
  }
}

// ── Section header ────────────────────────────────────────────────────────────

class _SectionHeader extends StatelessWidget {
  final String title;
  const _SectionHeader(this.title);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 4),
      child: Text(
        title.toUpperCase(),
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: Theme.of(context).colorScheme.primary,
              letterSpacing: 1.1,
              fontWeight: FontWeight.w600,
            ),
      ),
    );
  }
}
