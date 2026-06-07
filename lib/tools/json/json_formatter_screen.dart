import 'dart:developer';

import "package:dash_tools/common/code_field.dart";
import 'package:dash_tools/common/extensions.dart';
import 'package:dash_tools/l10n/l10n.dart';
import 'package:dash_tools/tools/clipboard_service.dart';
import "package:dash_tools/widgets/copy_button.dart";
import "package:dash_tools/widgets/flex_action_bar.dart";
import 'package:dash_tools/common/app_settings.dart';
import 'package:dash_tools/common/editor_themes.dart';
import "package:flutter/material.dart";
import 'package:flutter_riverpod/flutter_riverpod.dart';

import "package:code_forge/code_forge.dart";
import "package:re_highlight/languages/json.dart";
import 'package:yaru/yaru.dart';
import "json_screen_controller.dart";

class JsonFormatterScreen extends ConsumerStatefulWidget {
  const JsonFormatterScreen({super.key});

  @override
  ConsumerState createState() => _JsonFormatterScreenState();
}

class _JsonFormatterScreenState extends ConsumerState<JsonFormatterScreen> {
  late final CodeForgeController outputController = CodeForgeController();
  final TextEditingController _queryController = TextEditingController();
  String? _savedJson;
  bool _queryError = false;
  bool _hasError = false;
  int? _errorLine;

  static const _kErrLineId = 'json_parse_err_line';
  static const _kErrGutterId = 'json_parse_err_gutter';

  @override
  void initState() {
    _populate();
    outputController.addListener(_clearError);
    AppSettings.instance.addListener(_onSettingsChanged);
    super.initState();
  }

  void _onSettingsChanged() => setState(() {});

  @override
  void dispose() {
    AppSettings.instance.removeListener(_onSettingsChanged);
    outputController.removeListener(_clearError);
    outputController.dispose();
    _queryController.dispose();
    super.dispose();
  }

  void _clearError() {
    if (_hasError) {
      _errorLine = null;
      setState(() => _hasError = false);
      outputController.removeLineDecoration(_kErrLineId);
      outputController.removeGutterDecoration(_kErrGutterId);
    }
  }

  void _applyError(int line, String message) {
    _errorLine = line;
    setState(() => _hasError = true);
    _applyErrorDecorations();
  }

  void _applyErrorDecorations() {
    if (_errorLine == null) return;
    final scheme = Theme.of(context).colorScheme;
    final l = (_errorLine! - 1).clamp(0, 999999);

    outputController.addLineDecoration(
      LineDecoration(
        id: _kErrLineId,
        startLine: l,
        endLine: l,
        type: LineDecorationType.wavyUnderline,
        color: scheme.error,
      ),
    );
    outputController.addGutterDecoration(
      GutterDecoration(
        id: _kErrGutterId,
        startLine: l,
        endLine: l,
        type: GutterDecorationType.colorBar,
        color: scheme.error,
      ),
    );
  }

  @override
  void reassemble() {
    super.reassemble();
    if (_hasError && _errorLine != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _applyErrorDecorations();
      });
    }
  }

  void _onQueryChanged(String expr) {
    if (expr.trim().isEmpty) {
      _clearQuery();
      return;
    }
    _savedJson ??= outputController.text;
    try {
      final result = ref
          .read(jsonControllerProvider.notifier)
          .queryJson(_savedJson!, expr);
      outputController.text = result;
      if (_queryError) setState(() => _queryError = false);
    } catch (_) {
      if (!_queryError) setState(() => _queryError = true);
    }
  }

  void _clearQuery() {
    if (_savedJson != null) {
      outputController.text = _savedJson!;
      _savedJson = null;
    }
    _queryController.clear();
    if (_queryError) setState(() => _queryError = false);
  }

  void _populate() {
    final result = ref
        .read(jsonControllerProvider.notifier)
        .process(kSampleJson);
    if (result case JsonFormatSuccess(:final output)) {
      outputController.text = output;
    }
  }

  Map<String, TextStyle> get _theme =>
      resolveEditorTheme(AppSettings.instance.codeEditorTheme, Theme.of(context).brightness);

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final pageController = ref.watch(jsonControllerProvider.notifier);
    final pageState = ref.watch(jsonControllerProvider);

    ref.listen(jsonControllerProvider, (previous, next) {
      log("jsonPageProvider changed from $previous to $next");
    });

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        mainAxisSize: MainAxisSize.max,
        children: [
          FlexActionBar(
            children: <Widget>[
              YaruOptionButton(
                onPressed: () {
                  outputController.text = '';
                },
                child: const Icon(Icons.clear_rounded),
              ),
              YaruOptionButton(
                onPressed: () async {
                  final cl = await getClipboardContent();
                  if (cl != null) {
                    outputController.text = cl;
                  }
                },
                child: const Icon(Icons.paste_rounded),
              ),
              OutlinedButton(
                onPressed: () {
                  outputController.text = pageController.sample;
                },
                child: Text(l10n.sample),
              ),
              DropdownButton<JsonMode>(
                value: pageState.mode,
                onChanged: (JsonMode? m) {
                  pageController.changeMode(m);
                },
                items: JsonMode.values
                    .map(
                      (e) => DropdownMenuItem(
                        value: e,
                        child: Text(e.localizedName(l10n)),
                      ),
                    )
                    .toList(),
              ),
              const Spacer(),
              ElevatedButton(
                onPressed: () {
                  final result = ref
                      .read(jsonControllerProvider.notifier)
                      .process(outputController.text);
                  switch (result) {
                    case JsonFormatSuccess(:final output):
                      outputController.text = output;
                      _clearError();
                    case JsonFormatError(:final message, :final line):
                      _applyError(line, message);
                  }
                },
                child: Text(l10n.format),
              ),
              CopyButton(
                showText: false,
                copyCallback: () {
                  pasteContentToClipboard(outputController.text);
                },
              ),
            ].interleave(const SizedBox(width: 8)),
          ),
          Expanded(
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(kYaruButtonRadius),
                border: Border.all(
                  color: _hasError
                      ? Theme.of(context).colorScheme.error
                      : Theme.of(context).colorScheme.outline,
                  width: _hasError ? 1.5 : 1.0,
                ),
              ),
              child: CodeForge(
                key: ValueKey(AppSettings.instance.codeEditorTheme),
                editorTheme: _theme,
                language: langJson,
                controller: outputController,
                lineWrap: false,
                enableGutter: true,
                enableFolding: true,
                gutterStyle: GutterStyle(
                  errorLineNumberColor: Theme.of(context).colorScheme.error,
                ),
                finderBuilder: (context, controller) =>
                    CodeFindPanelView(controller: controller),
              ),
            ),
          ),
          const SizedBox(height: 6),
          TextField(
            controller: _queryController,
            decoration: InputDecoration(
              hintText: l10n.jsonQueryHint,
              errorText: _queryError ? l10n.jsonQueryInvalid : null,
              isDense: true,
              prefixIcon: const Icon(Icons.filter_alt_outlined, size: 18),
              suffixIcon: _savedJson != null
                  ? IconButton(
                      icon: const Icon(Icons.close, size: 18),
                      tooltip: l10n.jsonQueryClear,
                      onPressed: _clearQuery,
                    )
                  : null,
              border: const OutlineInputBorder(),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 10,
              ),
            ),
            onChanged: _onQueryChanged,
          ),
        ],
      ),
    );
  }
}

extension JsonModeX on JsonMode {
  String localizedName(AppLocalizations l10n) => switch (this) {
    JsonMode.minify => l10n.jsonModeMinify,
    JsonMode.twoSpaces => l10n.jsonModeTwoSpaces,
    JsonMode.fourSpaces => l10n.jsonModeFourSpaces,
    JsonMode.tab => l10n.jsonModeTab,
  };
}
