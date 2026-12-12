import 'package:dash_tools/l10n/l10n.dart';
import 'package:dash_tools/common/app_settings.dart';
import 'package:dash_tools/common/app_theme.dart';
import 'package:dash_tools/common/tool_input_cache.dart';
import 'package:dash_tools/tools/case_converter/case_converter.dart';
import 'package:dash_tools/tools/case_converter/case_converter_controller.dart';
import 'package:dash_tools/widgets/clear_text.dart';
import 'package:dash_tools/widgets/copyable_value.dart';
import 'package:flutter/material.dart';

const _kCacheKey = 'case_converter';

class CaseConverterScreen extends StatefulWidget {
  const CaseConverterScreen({super.key});

  @override
  State<CaseConverterScreen> createState() => _CaseConverterScreenState();
}

class _CaseConverterScreenState extends State<CaseConverterScreen> {
  final _controller = CaseConverterController();
  final _cache = CachedInput(_kCacheKey);
  late final _inputTec = TextEditingController();
  late final _inputFocus = FocusNode();

  @override
  void initState() {
    super.initState();
    _inputTec.addListener(_onInput);
    ToolInputCache.load(_kCacheKey).then((v) {
      if (!mounted) return;
      if (v != null && v.isNotEmpty) {
        _inputTec.text = _cache.prefill(v);
      } else if (AppSettings.instance.sampleOnFirstOpen) {
        _inputTec.text = _cache.prefill(CaseConverterController.sample);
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
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(8, 8, 8, 0),
          child: TextField(
            controller: _inputTec,
            focusNode: _inputFocus,
            decoration: InputDecoration(
              labelText: context.l10n.caseInput,
              hintText: context.l10n.caseInputHint,
              suffixIcon: ClearTextIcon(controller: _inputTec, focusNode: _inputFocus),
            ),
          ),
        ),
        Expanded(
          child: ListenableBuilder(
            listenable: _controller,
            builder: (_, _) => ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
              itemCount: CaseStyle.values.length,
              separatorBuilder: (_, _) => AppSpacing.gapBox,
              itemBuilder: (_, index) {
                final style = CaseStyle.values[index];
                final value = _controller.results[style] ?? '';
                return CopyableValue(label: style.label, value: value, decorated: true);
              },
            ),
          ),
        ),
      ],
    );
  }
}
