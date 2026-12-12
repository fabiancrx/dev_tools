import 'package:dash_tools/common/app_settings.dart';
import 'package:dash_tools/common/tool_input_cache.dart';
import 'package:dash_tools/l10n/l10n.dart';
import 'package:dash_tools/tools/query_string/query_string_controller.dart';
import 'package:dash_tools/widgets/output_text_field.dart';
import 'package:dash_tools/widgets/tool_scaffold.dart';
import 'package:flutter/material.dart';

const _kCacheKey = 'query_string';

class QueryStringScreen extends StatefulWidget {
  const QueryStringScreen({super.key, this.initialInput});

  /// Text to open with instead of the saved input or the sample.
  final String? initialInput;

  @override
  State<QueryStringScreen> createState() => _QueryStringScreenState();
}

class _QueryStringScreenState extends State<QueryStringScreen> {
  final _controller = QueryStringController();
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
        _inputTec.text = input;
      } else if (v != null && v.isNotEmpty) {
        _inputTec.text = _cache.prefill(v);
      } else if (AppSettings.instance.sampleOnFirstOpen) {
        _inputTec.text = _cache.prefill(QueryStringController.sample);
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
      actions: const [],
      input: TextField(
        controller: _inputTec,
        textAlignVertical: TextAlignVertical.top,
        decoration: InputDecoration(
          labelText: context.l10n.queryStringInput,
          hintText: 'foo=bar&baz=qux',
          alignLabelWithHint: true,
        ),
        expands: true,
        maxLines: null,
        minLines: null,
      ),
      output: OutputTextField(controller: _outputTec, label: l10n.output, saveExtension: 'json'),
    );
  }
}
