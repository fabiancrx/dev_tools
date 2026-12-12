import 'package:dash_tools/common/app_settings.dart';
import 'package:dash_tools/common/app_theme.dart';
import 'package:dash_tools/common/tool_input_cache.dart';
import 'package:dash_tools/l10n/l10n.dart';
import 'package:dash_tools/tools/url_encoder/url_encoder.dart';
import 'package:dash_tools/tools/url_encoder/url_encoder_controller.dart';
import 'package:dash_tools/widgets/output_text_field.dart';
import 'package:dash_tools/widgets/tool_scaffold.dart';
import 'package:flutter/material.dart';
import 'package:yaru/widgets.dart';

const _kCacheKey = 'url_encoder';

class UrlEncoderScreen extends StatefulWidget {
  const UrlEncoderScreen({super.key, this.initialInput});

  /// Text to open with instead of the saved input or the sample.
  final String? initialInput;

  @override
  State<UrlEncoderScreen> createState() => _UrlEncoderScreenState();
}

class _UrlEncoderScreenState extends State<UrlEncoderScreen> {
  final _controller = UrlEncoderController();
  final _cache = CachedInput(_kCacheKey);
  late final _inputTec = TextEditingController();
  late final _outputTec = TextEditingController();

  @override
  void initState() {
    super.initState();
    _inputTec.addListener(_onInput);
    _controller.addListener(() {
      if (_outputTec.text != _controller.output) {
        _outputTec.text = _controller.output;
      }
    });
    ToolInputCache.load(_kCacheKey).then((v) {
      if (!mounted) return;
      if (widget.initialInput case final input?) {
        _controller.setMode(UrlEncodeMode.decode);
        _inputTec.text = input;
      } else if (v != null && v.isNotEmpty) {
        _inputTec.text = _cache.prefill(v);
      } else if (AppSettings.instance.sampleOnFirstOpen) {
        _inputTec.text = _cache.prefill(UrlEncoderController.sample);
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
      onFileDropped: (text) => _inputTec.text = text,
      actions: [
        ListenableBuilder(
          listenable: _controller,
          builder: (_, _) => Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              ...UrlEncodeMode.values.map(
                (e) => YaruRadioButton<UrlEncodeMode>(
                  value: e,
                  groupValue: _controller.mode,
                  onChanged: (_) => _controller.setMode(e),
                  title: Text(e == UrlEncodeMode.encode ? context.l10n.base64ModeEncode : context.l10n.base64ModeDecode),
                ),
              ),
              AppSpacing.gapBox,
              YaruPopupMenuButton<UrlEncodeType>(
                child: Text(_controller.type == UrlEncodeType.component ? context.l10n.urlTypeComponent : context.l10n.urlTypeFull),
                itemBuilder: (_) => UrlEncodeType.values
                    .map(
                      (t) => PopupMenuItem(
                        value: t,
                        onTap: () => _controller.setType(t),
                        child: Text(t == UrlEncodeType.component ? context.l10n.urlTypeComponent : context.l10n.urlTypeFull),
                      ),
                    )
                    .toList(),
              ),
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
