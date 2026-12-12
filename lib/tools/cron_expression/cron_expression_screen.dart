import 'package:dash_tools/l10n/l10n.dart';
import 'package:dash_tools/common/app_settings.dart';
import 'package:dash_tools/common/app_theme.dart';
import 'package:dash_tools/common/tool_input_cache.dart';
import 'package:dash_tools/tools/cron_expression/cron_expression_controller.dart';
import 'package:dash_tools/tools/cron_expression/cron_l10n.dart';
import 'package:dash_tools/widgets/clear_text.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

const _kCacheKey = 'cron_expression';

// One colour per cron field — minute, hour, day-of-month, month, day-of-week.
// Used both in the input controller (text colouring) and the breakdown chips.
const _kFieldColors = [
  Color(0xFF29B6F6), // minute      — blue
  Color(0xFF66BB6A), // hour        — green
  Color(0xFFFFA726), // day-of-month — orange
  Color(0xFFAB47BC), // month       — purple
  Color(0xFF26A69A), // day-of-week — teal
];

class CronExpressionScreen extends StatefulWidget {
  const CronExpressionScreen({super.key, this.initialInput});

  /// Text to open with instead of the saved input or the sample.
  final String? initialInput;

  @override
  State<CronExpressionScreen> createState() => _CronExpressionScreenState();
}

class _CronExpressionScreenState extends State<CronExpressionScreen> {
  final _controller = CronExpressionController();
  final _cache = CachedInput(_kCacheKey);
  late final _inputTec = _CronFieldController();
  late final _inputFocus = FocusNode();
  bool _showReference = false;

  @override
  void initState() {
    super.initState();
    _inputTec.addListener(_onInput);
    ToolInputCache.load(_kCacheKey).then((v) {
      if (!mounted) return;
      if (widget.initialInput case final input?) {
        _inputTec.text = input;
      } else if (v != null && v.isNotEmpty) {
        _inputTec.text = _cache.prefill(v);
      } else if (AppSettings.instance.sampleOnFirstOpen) {
        _inputTec.text = _cache.prefill(CronExpressionController.sample);
      }
    });
  }

  void _onInput() {
    _controller.setInput(_inputTec.text);
    _cache.save(_inputTec.text);
  }

  @override
  void dispose() {
    _inputTec.dispose();
    _inputFocus.dispose();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(8),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _inputTec,
                          focusNode: _inputFocus,
                          style: AppTheme.of(context).monoStyle,
                          decoration: InputDecoration(
                            labelText: context.l10n.cronInput,
                            hintText: '*/5 * * * *',
                            suffixIcon: ClearTextIcon(controller: _inputTec, focusNode: _inputFocus),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      ListenableBuilder(
                        listenable: AppSettings.instance,
                        builder: (_, _) => AppSettings.instance.autoRun
                            ? const SizedBox.shrink()
                            : FilledButton(onPressed: _controller.run, child: Text(context.l10n.run)),
                      ),
                      IconButton(
                        tooltip: _showReference ? context.l10n.cronReferenceHide : context.l10n.cronReferenceShow,
                        isSelected: _showReference,
                        icon: const Icon(Icons.info_outline),
                        selectedIcon: const Icon(Icons.info),
                        onPressed: () => setState(() => _showReference = !_showReference),
                      ),
                    ],
                  ),
                  // B — field breakdown chips
                  ListenableBuilder(
                    listenable: _inputTec,
                    builder: (_, _) => _FieldBreakdown(expression: _inputTec.text),
                  ),
                  // Description / error
                  ListenableBuilder(
                    listenable: _controller,
                    builder: (_, _) {
                      if (_controller.error case final error?) {
                        return Padding(
                          padding: const EdgeInsets.fromLTRB(0, 8, 0, 0),
                          child: Text(
                            context.l10n.cronError(error),
                            style: TextStyle(color: Theme.of(context).colorScheme.error),
                          ),
                        );
                      }
                      final schedule = _controller.schedule;
                      if (schedule == null && !_controller.isReboot) return const SizedBox.shrink();
                      return Padding(
                        padding: const EdgeInsets.fromLTRB(0, 8, 0, 0),
                        child: Text(
                          schedule != null ? context.l10n.cronDescription(schedule) : context.l10n.cronRefReboot,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 8),
                  Expanded(
                    child: ListenableBuilder(
                      listenable: _controller,
                      builder: (_, _) {
                        final runs = _controller.nextRuns;
                        if (runs.isEmpty) return const SizedBox.shrink();
                        return ListView.builder(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          itemCount: runs.length,
                          itemBuilder: (_, index) {
                            final run = runs[index].toLocal();
                            return Padding(
                              padding: const EdgeInsets.symmetric(vertical: 3),
                              child: Row(
                                children: [
                                  SizedBox(
                                    width: 28,
                                    child: Text(
                                      '${index + 1}.',
                                      style: Theme.of(context).textTheme.bodySmall,
                                      textAlign: TextAlign.right,
                                    ),
                                  ),
                                  AppSpacing.gapBox,
                                  Text(
                                    DateFormat(context.l10n.cronRunDatePattern, context.l10n.localeName).format(run),
                                    style: AppTheme.of(context).monoStyle,
                                  ),
                                  const SizedBox(width: 12),
                                  // C — relative time
                                  Text(
                                    _relativeStr(context.l10n, run),
                                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                                    ),
                                  ),
                                ],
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
            if (_showReference) ...[
              const SizedBox(width: 8),
              const VerticalDivider(width: 1),
              const SizedBox(width: 8),
              const SizedBox(width: 340, child: _ReferencePanel()),
            ],
          ],
        ),
      ),
    );
  }
}

// ── A: Colour-coded input controller ─────────────────────────────────────────

/// Colours each of the 5 cron fields with a distinct hue.
/// Falls back to plain monochrome text when the expression isn't exactly 5
/// whitespace-separated tokens (e.g. while the user is mid-edit).
class _CronFieldController extends TextEditingController {
  _CronFieldController();

  @override
  TextSpan buildTextSpan({required BuildContext context, TextStyle? style, required bool withComposing}) {
    final raw = text;
    final wordMatches = RegExp(r'\S+').allMatches(raw).toList();
    if (wordMatches.length != 5) return TextSpan(text: raw, style: style);

    final spans = <TextSpan>[];
    int cursor = 0;
    for (int i = 0; i < 5; i++) {
      final m = wordMatches[i];
      if (m.start > cursor) {
        spans.add(TextSpan(text: raw.substring(cursor, m.start), style: style));
      }
      spans.add(
        TextSpan(
          text: raw.substring(m.start, m.end),
          style: (style ?? const TextStyle()).copyWith(color: _kFieldColors[i]),
        ),
      );
      cursor = m.end;
    }
    if (cursor < raw.length) {
      spans.add(TextSpan(text: raw.substring(cursor), style: style));
    }
    return TextSpan(children: spans);
  }
}

// ── B: Field breakdown chips ──────────────────────────────────────────────────

class _FieldBreakdown extends StatelessWidget {
  final String expression;
  const _FieldBreakdown({required this.expression});

  @override
  Widget build(BuildContext context) {
    final tokens = expression.trim().split(RegExp(r'\s+'));
    if (tokens.length != 5) return const SizedBox.shrink();
    final labels = context.l10n.cronFieldLabels.split(',');
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Row(
        children: [
          for (int i = 0; i < 5; i++) ...[
            if (i > 0) const SizedBox(width: 6),
            _FieldChip(value: tokens[i], label: labels[i], color: _kFieldColors[i]),
          ],
        ],
      ),
    );
  }
}

class _FieldChip extends StatelessWidget {
  final String value;
  final String label;
  final Color color;
  const _FieldChip({required this.value, required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.12),
            border: Border.all(color: color.withValues(alpha: 0.4)),
            borderRadius: BorderRadius.circular(4),
          ),
          child: Text(
            value,
            style: TextStyle(fontFamily: 'monospace', fontSize: 13, color: color, fontWeight: FontWeight.w600),
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: Theme.of(
            context,
          ).textTheme.labelSmall?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant),
        ),
      ],
    );
  }
}

// ── C: Relative time helper ───────────────────────────────────────────────────

String _relativeStr(AppLocalizations l10n, DateTime run) {
  final diff = run.difference(DateTime.now());
  if (diff.inDays >= 14) return l10n.cronInWeeks(diff.inDays ~/ 7);
  if (diff.inDays >= 1) return l10n.cronInDays(diff.inDays);
  if (diff.inHours >= 1) return l10n.cronInHours(diff.inHours);
  if (diff.inMinutes >= 1) return l10n.cronInMinutes(diff.inMinutes);
  return l10n.cronSoon;
}

// ── Reference panel ───────────────────────────────────────────────────────────

class _ReferencePanel extends StatelessWidget {
  const _ReferencePanel();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.only(bottom: 16),
      children: const [
        _FieldDiagram(),
        Divider(height: 24),
        _OperatorsSection(),
        Divider(height: 24),
        _AliasesSection(),
      ],
    );
  }
}

// ── Field diagram ─────────────────────────────────────────────────────────────

class _FieldDiagram extends StatelessWidget {
  const _FieldDiagram();

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(4, 12, 4, 6),
          child: Text(
            context.l10n.cronRefFields,
            style: Theme.of(context).textTheme.labelLarge?.copyWith(color: scheme.primary),
          ),
        ),
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(color: scheme.surfaceContainerHighest, borderRadius: BorderRadius.circular(6)),
          child: Text(
            context.l10n.cronRefDiagram,
            style: TextStyle(fontFamily: 'monospace', fontSize: 11.5, color: scheme.onSurface),
          ),
        ),
        const SizedBox(height: 6),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: Text(context.l10n.cronRefNames, style: Theme.of(context).textTheme.bodySmall),
        ),
      ],
    );
  }
}

// ── Operators ─────────────────────────────────────────────────────────────────

class _OperatorsSection extends StatelessWidget {
  const _OperatorsSection();

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final bodySmall = Theme.of(context).textTheme.bodySmall;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(4, 0, 4, 6),
          child: Text(
            context.l10n.cronRefOperators,
            style: Theme.of(context).textTheme.labelLarge?.copyWith(color: scheme.primary),
          ),
        ),
        for (final op in _operators(context.l10n))
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 3),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _chip(op.$1, scheme),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(op.$2, style: bodySmall),
                      Text(op.$3, style: bodySmall?.copyWith(color: scheme.onSurfaceVariant)),
                    ],
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

List<(String, String, String)> _operators(AppLocalizations l10n) => [
  ('*', l10n.cronRefAny, l10n.cronRefAnyExample),
  ('-', l10n.cronRefRange, l10n.cronRefRangeExample),
  (',', l10n.cronRefList, l10n.cronRefListExample),
  ('/', l10n.cronRefStep, l10n.cronRefStepExample),
];

// ── Aliases ───────────────────────────────────────────────────────────────────

class _AliasesSection extends StatelessWidget {
  const _AliasesSection();

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final bodySmall = Theme.of(context).textTheme.bodySmall;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(4, 0, 4, 6),
          child: Text(
            context.l10n.cronRefAliases,
            style: Theme.of(context).textTheme.labelLarge?.copyWith(color: scheme.primary),
          ),
        ),
        for (final alias in _aliases(context.l10n))
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 3),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _chip(alias.$1, scheme),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(alias.$3, style: bodySmall),
                      if (alias.$2.isNotEmpty)
                        Text(
                          alias.$2,
                          style: TextStyle(fontFamily: 'monospace', fontSize: 11, color: scheme.onSurfaceVariant),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

// (alias, equivalent, description)
List<(String, String, String)> _aliases(AppLocalizations l10n) => [
  ('@yearly', '0 0 1 1 *', l10n.cronRefYearly),
  ('@annually', '0 0 1 1 *', l10n.cronRefSameAs('@yearly')),
  ('@monthly', '0 0 1 * *', l10n.cronRefMonthly),
  ('@weekly', '0 0 * * 0', l10n.cronRefWeekly),
  ('@daily', '0 0 * * *', l10n.cronRefDaily),
  ('@midnight', '0 0 * * *', l10n.cronRefSameAs('@daily')),
  ('@hourly', '0 * * * *', l10n.cronRefHourly),
  ('@reboot', '', l10n.cronRefReboot),
];

// ── Shared helpers ────────────────────────────────────────────────────────────

Widget _chip(String label, ColorScheme scheme) => Container(
  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
  decoration: BoxDecoration(color: scheme.surfaceContainerHighest, borderRadius: BorderRadius.circular(4)),
  child: Text(
    label,
    style: TextStyle(fontFamily: 'monospace', fontSize: 12, color: scheme.onSurface),
  ),
);
