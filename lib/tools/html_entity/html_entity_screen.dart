import 'package:dash_tools/common/tool_input_cache.dart';
import 'package:dash_tools/l10n/l10n.dart';
import 'package:dash_tools/tools/html_entity/html_entity_controller.dart';
import 'package:dash_tools/widgets/output_text_field.dart';
import 'package:dash_tools/widgets/tool_scaffold.dart';
import 'package:flutter/material.dart';
import 'package:yaru/yaru.dart';

const _kCacheKey = 'html_entity';

class HtmlEntityScreen extends StatefulWidget {
  const HtmlEntityScreen({super.key, this.initialInput});

  /// Text to open with instead of the saved input or the sample.
  final String? initialInput;

  @override
  State<HtmlEntityScreen> createState() => _HtmlEntityScreenState();
}

class _HtmlEntityScreenState extends State<HtmlEntityScreen> {
  final _controller = HtmlEntityController();
  final _cache = CachedInput(_kCacheKey);
  late final _inputTec = TextEditingController(text: _controller.input);
  late final _outputTec = TextEditingController(text: _controller.output);

  @override
  void initState() {
    super.initState();
    _cache.prefill(_controller.input);
    _inputTec.addListener(_onInput);
    _controller.addListener(() => _outputTec.text = _controller.output);
    ToolInputCache.load(_kCacheKey).then((v) {
      if (!mounted) return;
      if (widget.initialInput case final input?) {
        _controller.setMode(HtmlEntityMode.decode);
        _inputTec.text = input;
      } else if (v != null && v.isNotEmpty) {
        _inputTec.text = _cache.prefill(v);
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
    _outputTec.dispose();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return ToolScaffold(
      onRun: _controller.run,
      actions: [
        ListenableBuilder(
          listenable: _controller,
          builder: (_, _) => Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              ...HtmlEntityMode.values.map(
                (e) => YaruRadioButton(
                  value: e,
                  groupValue: _controller.mode,
                  onChanged: (_) => _controller.setMode(e),
                  title: Text(e.label(l10n)),
                ),
              ),
              if (_controller.mode == HtmlEntityMode.encode) ...[
                const SizedBox(width: 16),
                YaruCheckButton(
                  value: _controller.encodeNonAscii,
                  onChanged: (v) => _controller.setEncodeNonAscii(v ?? false),
                  title: Text(context.l10n.htmlEncodeNonAscii),
                ),
              ],
            ],
          ),
        ),
      ],
      input: TextField(
        controller: _inputTec,
        textAlignVertical: TextAlignVertical.top,
        decoration: InputDecoration(labelText: l10n.input, alignLabelWithHint: true),
        expands: true,
        maxLines: null,
        minLines: null,
      ),
      output: OutputTextField(controller: _outputTec, label: l10n.output),
    );
  }
}

extension _HtmlEntityModeX on HtmlEntityMode {
  String label(AppLocalizations l10n) => switch (this) {
    HtmlEntityMode.encode => l10n.base64ModeEncode,
    HtmlEntityMode.decode => l10n.base64ModeDecode,
  };
}
