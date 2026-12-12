import 'package:dash_tools/l10n/l10n.dart';
import 'package:dash_tools/common/app_settings.dart';
import 'package:dash_tools/common/app_theme.dart';
import 'package:dash_tools/common/tool_input_cache.dart';
import 'package:dash_tools/tools/regex_tester/regex_tester.dart';
import 'package:dash_tools/tools/regex_tester/regex_tester_controller.dart';
import 'package:dash_tools/widgets/clear_text.dart';
import 'package:flutter/material.dart';

const _kCacheKeyPattern = 'regex_pattern';
const _kCacheKeyInput = 'regex_input';

class RegexTesterScreen extends StatefulWidget {
  const RegexTesterScreen({super.key, this.initialInput});

  /// Text to open with instead of the saved input or the sample.
  final String? initialInput;

  @override
  State<RegexTesterScreen> createState() => _RegexTesterScreenState();
}

class _RegexTesterScreenState extends State<RegexTesterScreen> {
  final _controller = RegexTesterController();
  final _patternCache = CachedInput(_kCacheKeyPattern);
  final _inputCache = CachedInput(_kCacheKeyInput);
  final _patternTec = TextEditingController();
  final _inputTec = _HighlightController();
  final _inputFocus = FocusNode();
  bool _showCheatsheet = false;

  @override
  void initState() {
    super.initState();
    _patternTec.addListener(() {
      _controller.setPattern(_patternTec.text);
      _patternCache.save(_patternTec.text);
    });
    // Guard: setRanges() also calls notifyListeners() on _inputTec; skip if
    // text hasn't changed to avoid an infinite listener loop.
    _inputTec.addListener(() {
      if (_inputTec.text == _controller.input) return;
      _controller.setInput(_inputTec.text);
      _inputCache.save(_inputTec.text);
    });
    ToolInputCache.load(_kCacheKeyPattern).then((v) {
      if (!mounted) return;
      if (widget.initialInput case final input?) {
        _controller.openLiteral(input);
        _patternTec.text = _controller.pattern;
      } else if (v != null && v.isNotEmpty) {
        _patternTec.text = _patternCache.prefill(v);
      } else if (AppSettings.instance.sampleOnFirstOpen) {
        _patternTec.text = _patternCache.prefill(RegexTesterController.samplePattern);
      }
    });
    ToolInputCache.load(_kCacheKeyInput).then((v) {
      if (!mounted) return;
      if (v != null && v.isNotEmpty) {
        _inputTec.text = _inputCache.prefill(v);
      } else if (AppSettings.instance.sampleOnFirstOpen) {
        _inputTec.text = _inputCache.prefill(RegexTesterController.sampleInput);
      }
    });
    _controller.addListener(() {
      _inputTec.setRanges(_controller.result.matches.map((m) => (m.start, m.end)).toList());
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _patternTec.dispose();
    _inputTec.dispose();
    _inputFocus.dispose();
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
                  _PatternSection(
                    controller: _controller,
                    tec: _patternTec,
                    cheatsheetActive: _showCheatsheet,
                    onCheatsheet: () => setState(() => _showCheatsheet = !_showCheatsheet),
                  ),
                  const SizedBox(height: 8),
                  Expanded(
                    flex: 2,
                    child: TextField(
                      controller: _inputTec,
                      focusNode: _inputFocus,
                      textAlignVertical: TextAlignVertical.top,
                      decoration: InputDecoration(
                        labelText: context.l10n.regexTestInput,
                        alignLabelWithHint: true,
                        suffixIcon: ClearTextIcon(controller: _inputTec, focusNode: _inputFocus),
                      ),
                      expands: true,
                      maxLines: null,
                      minLines: null,
                      style: const TextStyle(fontFamily: 'monospace'),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Expanded(
                    flex: 1,
                    child: ListenableBuilder(
                      listenable: _controller,
                      builder: (context, _) => _MatchList(controller: _controller),
                    ),
                  ),
                ],
              ),
            ),
            if (_showCheatsheet) ...[
              const SizedBox(width: 8),
              const VerticalDivider(width: 1),
              const SizedBox(width: 8),
              const SizedBox(width: 340, child: _CheatsheetPanel()),
            ],
          ],
        ),
      ),
    );
  }
}

// ── Pattern field + flags ─────────────────────────────────────────────────────

class _PatternSection extends StatelessWidget {
  const _PatternSection({
    required this.controller,
    required this.tec,
    required this.cheatsheetActive,
    required this.onCheatsheet,
  });

  final RegexTesterController controller;
  final TextEditingController tec;
  final bool cheatsheetActive;
  final VoidCallback onCheatsheet;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        final error = controller.result.error;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: tec,
              style: const TextStyle(fontFamily: 'monospace'),
              decoration: InputDecoration(
                labelText: context.l10n.regexPattern,
                hintText: context.l10n.regexHint(r'\b\w+\b'),
                errorText: error,
                prefixText: '/',
                suffixText: '/',
              ),
            ),
            const SizedBox(height: AppSpacing.gap),
            Row(
              children: [
                Expanded(
                  child: Wrap(
                    spacing: 6,
                    children: [
                      _FlagChip(
                        label: context.l10n.regexCaseSensitive,
                        selected: controller.caseSensitive,
                        onSelected: controller.setCaseSensitive,
                      ),
                      _FlagChip(
                        label: context.l10n.regexMultiline,
                        selected: controller.multiLine,
                        onSelected: controller.setMultiLine,
                      ),
                      _FlagChip(label: context.l10n.regexDotAll, selected: controller.dotAll, onSelected: controller.setDotAll),
                      _FlagChip(label: 'Unicode', selected: controller.unicode, onSelected: controller.setUnicode),
                    ],
                  ),
                ),
                IconButton(
                  tooltip: cheatsheetActive ? context.l10n.regexCheatsheetHide : context.l10n.regexCheatsheetShow,
                  isSelected: cheatsheetActive,
                  icon: const Icon(Icons.info_outline),
                  selectedIcon: const Icon(Icons.info),
                  onPressed: onCheatsheet,
                ),
              ],
            ),
          ],
        );
      },
    );
  }
}

class _FlagChip extends StatelessWidget {
  const _FlagChip({required this.label, required this.selected, required this.onSelected});

  final String label;
  final bool selected;
  final ValueChanged<bool> onSelected;

  @override
  Widget build(BuildContext context) {
    return FilterChip(
      label: Text(label),
      selected: selected,
      onSelected: onSelected,
      visualDensity: VisualDensity.compact,
    );
  }
}

// ── Match list ────────────────────────────────────────────────────────────────

class _MatchList extends StatelessWidget {
  const _MatchList({required this.controller});

  final RegexTesterController controller;

  @override
  Widget build(BuildContext context) {
    final result = controller.result;
    final scheme = Theme.of(context).colorScheme;

    if (controller.pattern.isEmpty) {
      return Center(child: Text(context.l10n.regexEmpty));
    }
    if (controller.isSlow) {
      return Center(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox.square(dimension: 16, child: CircularProgressIndicator(strokeWidth: 2)),
            const SizedBox(width: 12),
            Flexible(child: Text(context.l10n.regexSlow)),
            IconButton(
              icon: const Icon(Icons.stop_circle_outlined),
              tooltip: context.l10n.regexStop,
              onPressed: controller.stop,
            ),
          ],
        ),
      );
    }
    if (result.error != null) {
      return Center(
        child: Text(context.l10n.regexFixPattern, style: TextStyle(color: scheme.onSurfaceVariant)),
      );
    }
    if (result.stopped) {
      return Center(
        child: Text(context.l10n.regexStopped, style: TextStyle(color: scheme.onSurfaceVariant)),
      );
    }
    if (result.matches.isEmpty) {
      return Center(
        child: Text(context.l10n.regexNoMatches, style: TextStyle(color: scheme.onSurfaceVariant)),
      );
    }

    final count = result.matches.length;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: AppSpacing.gap),
          child: Text(
            result.capped ? context.l10n.regexMatchCountCapped(count) : context.l10n.regexMatchCount(count),
            style: TextStyle(fontSize: 12, color: scheme.onSurfaceVariant),
          ),
        ),
        Expanded(
          child: ListView.separated(
            itemCount: result.matches.length,
            separatorBuilder: (_, _) => const Divider(height: 1),
            itemBuilder: (context, i) => _MatchTile(index: i, match: result.matches[i]),
          ),
        ),
      ],
    );
  }
}

class _MatchTile extends StatelessWidget {
  const _MatchTile({required this.index, required this.match});

  final int index;
  final RegexMatchResult match;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 2),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 28,
            alignment: Alignment.center,
            child: Text('${index + 1}', style: TextStyle(fontSize: 11, color: scheme.onSurfaceVariant)),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  match.full,
                  style: TextStyle(
                    fontFamily: 'monospace',
                    fontWeight: FontWeight.w600,
                    backgroundColor: scheme.primaryContainer.withValues(alpha: 0.5),
                  ),
                ),
                if (match.groups.isNotEmpty) ...[
                  const SizedBox(height: 2),
                  for (int i = 0; i < match.groups.length; i++)
                    Text(
                      '${context.l10n.regexGroup(i + 1)}: ${match.groups[i] ?? '(null)'}',
                      style: TextStyle(fontSize: 12, fontFamily: 'monospace', color: scheme.onSurfaceVariant),
                    ),
                ],
              ],
            ),
          ),
          Text('${match.start}–${match.end}', style: TextStyle(fontSize: 11, color: scheme.onSurfaceVariant)),
        ],
      ),
    );
  }
}

// ── Regex cheatsheet ──────────────────────────────────────────────────────────

class _CheatsheetPanel extends StatelessWidget {
  const _CheatsheetPanel();

  @override
  Widget build(BuildContext context) {
    final sections = _cheatsheetSections(context.l10n);
    return ListView.builder(
      padding: const EdgeInsets.only(bottom: 16),
      itemCount: sections.length,
      itemBuilder: (context, i) => _SectionTile(section: sections[i]),
    );
  }
}

class _SectionTile extends StatelessWidget {
  const _SectionTile({required this.section});

  final _CheatsheetSection section;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final bodySmall = Theme.of(context).textTheme.bodySmall;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(4, 12, 4, 6),
          child: Text(section.title, style: Theme.of(context).textTheme.labelLarge?.copyWith(color: scheme.primary)),
        ),
        for (final (expr, desc) in section.entries)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 2),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  width: 108,
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: scheme.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    expr,
                    style: TextStyle(fontFamily: 'monospace', fontSize: 12, color: scheme.onSurface),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(child: Text(desc, style: bodySmall)),
              ],
            ),
          ),
        const Divider(height: 20),
      ],
    );
  }
}

class _CheatsheetSection {
  const _CheatsheetSection(this.title, this.entries);
  final String title;
  final List<(String, String)> entries;
}

List<_CheatsheetSection> _cheatsheetSections(AppLocalizations l10n) => [
  _CheatsheetSection(l10n.regexRefCharacters, [
    ('.', l10n.regexRefAnyCharacterExceptNewline),
    ('[A-Z]', l10n.regexRefCharacterRange),
    ('[abc]', l10n.regexRefCharacterSet),
    ('[^abc]', l10n.regexRefNegatedSet),
    (r'\d', l10n.regexRefDigit),
    (r'\D', l10n.regexRefNonDigit),
    (r'\w', l10n.regexRefWordCharacter),
    (r'\W', l10n.regexRefNonWordCharacter),
    (r'\s', l10n.regexRefAnyWhitespace),
    (r'\S', l10n.regexRefNonWhitespace),
  ]),
  _CheatsheetSection(l10n.regexRefQuantifiers, [
    ('a*', l10n.regexRefZeroOrMoreGreedy),
    ('a+', l10n.regexRefOneOrMoreGreedy),
    ('a?', l10n.regexRefZeroOrOneGreedy),
    ('a{2}', l10n.regexRefExactly2),
    ('a{2,}', l10n.regexRefAtLeast2),
    ('a{2,5}', l10n.regexRefBetween2And5),
    ('a*?', l10n.regexRefZeroOrMoreLazy),
    ('a+?', l10n.regexRefOneOrMoreLazy),
    ('a??', l10n.regexRefZeroOrOneLazy),
  ]),
  _CheatsheetSection(l10n.regexRefAnchors, [
    ('^', l10n.regexRefStartOfString),
    (r'$', l10n.regexRefEndOfString),
    (r'\b', l10n.regexRefWordBoundary),
    (r'\B', l10n.regexRefNonWordBoundary),
  ]),
  _CheatsheetSection(l10n.regexRefGroups, [
    ('(abc)', l10n.regexRefCapturingGroup),
    ('(?:abc)', l10n.regexRefNonCapturingGroup),
    ('(?<name>abc)', l10n.regexRefNamedCapturingGroup),
    (r'\1', l10n.regexRefBackreferenceToGroup1),
    (r'\k<name>', l10n.regexRefNamedBackreference),
    ('a|b', l10n.regexRefAlternation),
  ]),
  _CheatsheetSection(l10n.regexRefLookaround, [
    ('(?=abc)', l10n.regexRefPositiveLookahead),
    ('(?!abc)', l10n.regexRefNegativeLookahead),
    ('(?<=abc)', l10n.regexRefPositiveLookbehind),
    ('(?<!abc)', l10n.regexRefNegativeLookbehind),
  ]),
  _CheatsheetSection(l10n.regexRefWhitespace, [
    (r'\t', l10n.regexRefTab),
    (r'\n', l10n.regexRefNewline),
    (r'\r', l10n.regexRefCarriageReturn),
    (r'\f', l10n.regexRefFormFeed),
    (r'\0', l10n.regexRefNullCharacter),
  ]),
  _CheatsheetSection(l10n.regexRefEscaping, [
    (r'\.', l10n.regexRefLiteralDot),
    (r'\*', l10n.regexRefLiteralAsterisk),
    (r'\+', l10n.regexRefLiteralPlus),
    (r'\?', l10n.regexRefLiteralQuestionMark),
    (r'\(', l10n.regexRefLiteralParenthesis),
    (r'\[', l10n.regexRefLiteralBracket),
    (r'\{', l10n.regexRefLiteralBrace),
    (r'\\', l10n.regexRefLiteralBackslash),
    (r'\^', l10n.regexRefLiteralCaret),
    (r'\$', l10n.regexRefLiteralDollarSign),
    (r'\|', l10n.regexRefLiteralPipe),
  ]),
];

// ── Highlight TextEditingController ──────────────────────────────────────────

class _HighlightController extends TextEditingController {
  List<(int start, int end)> _ranges = [];

  void setRanges(List<(int, int)> ranges) {
    _ranges = ranges;
    notifyListeners();
  }

  @override
  TextSpan buildTextSpan({required BuildContext context, TextStyle? style, required bool withComposing}) {
    final text = this.text;
    if (_ranges.isEmpty || text.isEmpty) {
      return TextSpan(style: style, text: text);
    }

    final highlightColor = Theme.of(context).colorScheme.primaryContainer.withValues(alpha: 0.6);
    final spans = <TextSpan>[];
    int cursor = 0;

    for (final (start, end) in _ranges) {
      final s = start.clamp(0, text.length);
      final e = end.clamp(0, text.length);
      if (s < cursor) continue;
      if (s > cursor) {
        spans.add(TextSpan(text: text.substring(cursor, s), style: style));
      }
      if (e > s) {
        spans.add(
          TextSpan(
            text: text.substring(s, e),
            style: (style ?? const TextStyle()).copyWith(backgroundColor: highlightColor),
          ),
        );
      }
      cursor = e;
    }

    if (cursor < text.length) {
      spans.add(TextSpan(text: text.substring(cursor), style: style));
    }

    return TextSpan(children: spans);
  }
}
