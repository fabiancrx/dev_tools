import 'package:code_forge/code_forge.dart';
import 'package:dash_tools/l10n/l10n.dart';
import 'package:dash_tools/common/app_settings.dart';
import 'package:dash_tools/common/editor_themes.dart';
import 'package:dash_tools/common/tool_input_cache.dart';
import 'package:dash_tools/tools/clipboard_service.dart';
import 'package:dash_tools/tools/docker/docker_run_to_compose.dart';
import 'package:dash_tools/tools/docker/docker_run_to_compose_controller.dart';
import 'package:dash_tools/widgets/code_editor_field.dart';
import 'package:dash_tools/widgets/copy_button.dart';
import 'package:dash_tools/widgets/error_text.dart';
import 'package:dash_tools/widgets/tool_scaffold.dart';
import 'package:flutter/material.dart';
import 'package:re_highlight/languages/bash.dart';
import 'package:re_highlight/languages/yaml.dart';

const _kCacheKey = 'docker_run_compose';

class DockerRunToComposeScreen extends StatefulWidget {
  const DockerRunToComposeScreen({super.key, this.initialInput});

  /// Text to open with instead of the saved input or the sample.
  final String? initialInput;

  @override
  State<DockerRunToComposeScreen> createState() => _DockerRunToComposeScreenState();
}

class _DockerRunToComposeScreenState extends State<DockerRunToComposeScreen> {
  final _controller = DockerRunToComposeController();
  final _cache = CachedInput(_kCacheKey);
  final _inputController = CodeForgeController();
  final _outputController = CodeForgeController();

  @override
  void initState() {
    super.initState();
    _inputController.addListener(_onInput);
    _controller.addListener(() {
      if (_outputController.text != _controller.output) {
        _outputController.text = _controller.output;
      }
    });
    ToolInputCache.load(_kCacheKey).then((v) {
      if (!mounted) return;
      if (widget.initialInput case final input?) {
        _inputController.text = input;
      } else if (v != null && v.isNotEmpty) {
        _inputController.text = _cache.prefill(v);
      } else if (AppSettings.instance.sampleOnFirstOpen) {
        _inputController.text = _cache.prefill(dockerRunSample.trim());
      }
    });
    AppSettings.instance.addListener(_onSettingsChanged);
  }

  void _onInput() {
    _controller.setInput(_inputController.text);
    _cache.save(_inputController.text);
  }

  void _onSettingsChanged() => setState(() {});

  @override
  void dispose() {
    AppSettings.instance.removeListener(_onSettingsChanged);
    _inputController.dispose();
    _outputController.dispose();
    _controller.dispose();
    super.dispose();
  }

  Map<String, TextStyle> get _theme =>
      resolveEditorTheme(AppSettings.instance.codeEditorTheme, Theme.of(context).brightness);

  @override
  Widget build(BuildContext context) {
    return ToolScaffold(
      onRun: _controller.run,
      actions: [
        TextButton.icon(
          icon: const Icon(Icons.auto_awesome_outlined, size: 16),
          label: Text(context.l10n.sample),
          onPressed: () => _inputController.text = dockerRunSample.trim(),
        ),
      ],
      outputActions: [
        ListenableBuilder(
          listenable: _controller,
          builder: (_, _) => CopyButton(copyCallback: () => pasteContentToClipboard(_controller.output)),
        ),
      ],
      input: ListenableBuilder(
        listenable: _controller,
        builder: (context, _) => Column(
          children: [
            Expanded(
              child: CodeEditorField(controller: _inputController, language: langBash, editorTheme: _theme),
            ),
            if (_controller.error case final error?)
              ErrorText(switch (error) {
                DockerParseError.noImage => context.l10n.dockerErrorNoImage,
                DockerParseError.unterminatedQuote => context.l10n.dockerErrorQuote,
                DockerParseError.other => context.l10n.dockerErrorOther,
              }),
          ],
        ),
      ),
      output: CodeEditorField(controller: _outputController, language: langYaml, editorTheme: _theme, readOnly: true),
    );
  }
}
