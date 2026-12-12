import 'package:code_forge/code_forge.dart';
import 'package:dash_tools/common/app_settings.dart';
import 'package:dash_tools/common/tool_input_cache.dart';
import 'package:dash_tools/common/code_field.dart';
import 'package:dash_tools/common/editor_themes.dart';
import 'package:dash_tools/common/extensions.dart';
import 'package:dash_tools/l10n/l10n.dart';
import 'package:dash_tools/tools/clipboard_service.dart';
import 'package:dash_tools/widgets/copy_button.dart';
import 'package:dash_tools/widgets/flex_action_bar.dart';
import 'package:flutter/material.dart';
import 'package:re_highlight/languages/json.dart';
import 'package:yaru/yaru.dart';
import 'json_screen_controller.dart';

const _kCacheKey = 'json_formatter';

class JsonFormatterScreen extends StatefulWidget {
  const JsonFormatterScreen({super.key, this.initialInput});

  /// Text to open with instead of the saved input or the sample.
  final String? initialInput;

  @override
  State<JsonFormatterScreen> createState() => _JsonFormatterScreenState();
}

class _JsonFormatterScreenState extends State<JsonFormatterScreen> {
  final _controller = JsonPageController();
  final _cache = CachedInput(_kCacheKey);
  final _outputController = CodeForgeController();
  final _queryController = TextEditingController();

  /// The user's document while the editor shows a query result instead.
  String? _savedJson;
  bool _queryError = false;
  bool _hasError = false;
  int? _errorLine;

  static const _kErrLineId = 'json_parse_err_line';
  static const _kErrGutterId = 'json_parse_err_gutter';

  @override
  void initState() {
    super.initState();
    _outputController.addListener(_onOutput);
    AppSettings.instance.addListener(_onSettingsChanged);
    ToolInputCache.load(_kCacheKey).then((v) {
      if (!mounted) return;
      if (widget.initialInput case final input?) {
        _outputController.text = switch (_controller.process(input)) {
          JsonFormatSuccess(:final output) => output,
          JsonFormatError() => input,
        };
      } else if (v != null && v.isNotEmpty) {
        _outputController.text = _cache.prefill(v);
      } else if (AppSettings.instance.sampleOnFirstOpen) {
        _populate();
      }
    });
  }

  void _onOutput() {
    _clearError();
    if (_savedJson == null) _cache.save(_outputController.text);
  }

  void _onSettingsChanged() => setState(() {});

  @override
  void dispose() {
    AppSettings.instance.removeListener(_onSettingsChanged);
    _outputController.removeListener(_onOutput);
    _outputController.dispose();
    _queryController.dispose();
    _controller.dispose();
    super.dispose();
  }

  void _clearError() {
    if (_hasError) {
      _errorLine = null;
      setState(() => _hasError = false);
      _outputController.removeLineDecoration(_kErrLineId);
      _outputController.removeGutterDecoration(_kErrGutterId);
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
    _outputController.addLineDecoration(
      LineDecoration(
        id: _kErrLineId,
        startLine: l,
        endLine: l,
        type: LineDecorationType.wavyUnderline,
        color: scheme.error,
      ),
    );
    _outputController.addGutterDecoration(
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
    final document = _savedJson ?? _outputController.text;
    try {
      final result = _controller.queryJson(document, expr);
      // Set before the editor changes, so the result isn't saved.
      setState(() {
        _savedJson = document;
        _queryError = false;
      });
      _outputController.text = result;
    } catch (_) {
      if (!_queryError) setState(() => _queryError = true);
    }
  }

  void _clearQuery() {
    if (_savedJson != null) {
      _outputController.text = _savedJson!;
    }
    _queryController.clear();
    setState(() {
      _savedJson = null;
      _queryError = false;
    });
  }

  /// Replaces the document, ending any active query on the old one.
  void _replaceDocument(String text) {
    _clearQuery();
    _outputController.text = text;
  }

  void _populate() {
    final result = _controller.process(kSampleJson);
    if (result case JsonFormatSuccess(:final output)) {
      _outputController.text = _cache.prefill(output);
    }
  }

  Map<String, TextStyle> get _theme =>
      resolveEditorTheme(AppSettings.instance.codeEditorTheme, Theme.of(context).brightness);

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        mainAxisSize: MainAxisSize.max,
        children: [
          FlexActionBar(
            children: <Widget>[
              YaruOptionButton(onPressed: () => _replaceDocument(''), child: const Icon(Icons.clear_rounded)),
              YaruOptionButton(
                onPressed: () async {
                  final cl = await getClipboardContent();
                  if (cl != null && mounted) _replaceDocument(cl);
                },
                child: const Icon(Icons.paste_rounded),
              ),
              OutlinedButton(onPressed: () => _replaceDocument(_controller.sample), child: Text(l10n.sample)),
              ListenableBuilder(
                listenable: _controller,
                builder: (_, _) => DropdownButton<JsonMode>(
                  value: _controller.mode,
                  onChanged: _controller.changeMode,
                  items: JsonMode.values
                      .map((e) => DropdownMenuItem(value: e, child: Text(e.localizedName(l10n))))
                      .toList(),
                ),
              ),
              const Spacer(),
              ElevatedButton(
                onPressed: () {
                  final result = _controller.process(_outputController.text);
                  switch (result) {
                    case JsonFormatSuccess(:final output):
                      _outputController.text = output;
                      _clearError();
                    case JsonFormatError(:final message, :final line):
                      _applyError(line, message);
                  }
                },
                child: Text(l10n.format),
              ),
              CopyButton(showText: false, copyCallback: () => pasteContentToClipboard(_outputController.text)),
            ].interleave(const SizedBox(width: 8)),
          ),
          Expanded(
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(kYaruButtonRadius),
                border: Border.all(
                  color: _hasError ? Theme.of(context).colorScheme.error : Theme.of(context).colorScheme.outline,
                  width: _hasError ? 1.5 : 1.0,
                ),
              ),
              child: CodeForge(
                key: ValueKey(AppSettings.instance.codeEditorTheme),
                editorTheme: _theme,
                language: langJson,
                controller: _outputController,
                lineWrap: false,
                enableGutter: true,
                enableFolding: true,
                gutterStyle: GutterStyle(errorLineNumberColor: Theme.of(context).colorScheme.error),
                finderBuilder: (context, controller) => CodeFindPanelView(controller: controller),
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
              suffixIcon: _savedJson != null || _queryError
                  ? IconButton(
                      icon: const Icon(Icons.close, size: 18),
                      tooltip: l10n.jsonQueryClear,
                      onPressed: _clearQuery,
                    )
                  : null,
              border: const OutlineInputBorder(),
              contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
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
