import 'dart:io';

import 'package:dash_tools/l10n/l10n.dart';
import 'package:dash_tools/common/app_settings.dart';
import 'package:dash_tools/common/app_theme.dart';
import 'package:dash_tools/tools/clipboard_service.dart';
import 'package:dash_tools/widgets/copy_button.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:super_context_menu/super_context_menu.dart';

/// A read-only output text field with a persistent copy button and a
/// right-click menu offering Copy / Save to file / Toggle line wrap.
///
/// Line-wrap state is local to the widget (not persisted) and toggles
/// between the standard wrapping TextField and a horizontally-scrollable
/// view. The horizontal mode swaps to [SelectableText] inside a scroll
/// view, which forfeits the field's caret but keeps select+copy working.
class OutputTextField extends StatefulWidget {
  final TextEditingController controller;
  final String? label;
  final TextStyle? style;

  /// File extension suggested in the save dialog (e.g. 'json', 'xml').
  final String saveExtension;

  const OutputTextField({super.key, required this.controller, this.label, this.style, this.saveExtension = 'txt'});

  @override
  State<OutputTextField> createState() => _OutputTextFieldState();
}

class _OutputTextFieldState extends State<OutputTextField> {
  bool get _wrap => AppSettings.instance.outputWrap;

  @override
  void initState() {
    super.initState();
    AppSettings.instance.addListener(_onSettingsChanged);
  }

  void _onSettingsChanged() => setState(() {});

  @override
  void dispose() {
    AppSettings.instance.removeListener(_onSettingsChanged);
    super.dispose();
  }

  Future<void> _copy() => pasteContentToClipboard(widget.controller.text);

  Future<void> _saveToFile() async {
    final path = await FilePicker.saveFile(dialogTitle: context.l10n.saveOutput, fileName: 'output.${widget.saveExtension}');
    if (path == null) return;
    await File(path).writeAsString(widget.controller.text);
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(context.l10n.savedTo(path))));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        ContextMenuWidget(
          menuProvider: (_) => Menu(
            children: [
              MenuAction(title: context.l10n.copy, callback: _copy),
              MenuAction(title: context.l10n.saveToFile, callback: _saveToFile),
              MenuSeparator(),
              MenuAction(
                title: _wrap ? context.l10n.wrapDisable : context.l10n.wrapEnable,
                callback: () => AppSettings.instance.setOutputWrap(!_wrap),
              ),
            ],
          ),
          child: _wrap ? _wrappedField(context) : _scrollableField(context),
        ),
        Positioned(top: 4, right: 4, child: CopyButton(showText: false, copyCallback: _copy)),
      ],
    );
  }

  Widget _wrappedField(BuildContext context) {
    final style = widget.style ?? AppTheme.of(context).monoStyle;
    return TextField(
      controller: widget.controller,
      readOnly: true,
      textAlignVertical: TextAlignVertical.top,
      decoration: InputDecoration(
        labelText: widget.label,
        alignLabelWithHint: true,
        // Right-pad so the copy button doesn't overlap text.
        contentPadding: const EdgeInsets.fromLTRB(12, 12, 56, 12),
      ),
      expands: true,
      maxLines: null,
      minLines: null,
      style: style,
    );
  }

  Widget _scrollableField(BuildContext context) {
    final style = widget.style ?? AppTheme.of(context).monoStyle;
    return InputDecorator(
      decoration: InputDecoration(
        labelText: widget.label,
        alignLabelWithHint: true,
        contentPadding: const EdgeInsets.fromLTRB(12, 12, 56, 12),
      ),
      child: ListenableBuilder(
        listenable: widget.controller,
        builder: (context, _) => Scrollbar(
          thumbVisibility: true,
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: SingleChildScrollView(child: SelectableText(widget.controller.text, style: style)),
          ),
        ),
      ),
    );
  }
}
