import 'package:code_forge/code_forge.dart';
import 'package:dash_tools/common/app_settings.dart';
import 'package:dash_tools/common/app_theme.dart';
import 'package:dash_tools/common/code_field.dart';
import 'package:flutter/material.dart';
import 'package:re_highlight/re_highlight.dart';

/// Bordered CodeForge editor — the shared wrapper used by every code-editing
/// tool screen. Handles the Container+BoxDecoration chrome, the theme-change
/// key, and the find panel so individual screens only pass semantic params.
class CodeEditorField extends StatelessWidget {
  final CodeForgeController controller;
  final Mode language;
  final Map<String, TextStyle> editorTheme;
  final bool readOnly;

  const CodeEditorField({
    super.key,
    required this.controller,
    required this.language,
    required this.editorTheme,
    this.readOnly = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppSpacing.gap),
        border: Border.all(color: Theme.of(context).colorScheme.outline),
      ),
      child: CodeForge(
        key: ValueKey(AppSettings.instance.codeEditorTheme),
        editorTheme: editorTheme,
        language: language,
        controller: controller,
        readOnly: readOnly,
        lineWrap: false,
        enableGutter: true,
        enableFolding: true,
        finderBuilder: (context, ctrl) => CodeFindPanelView(controller: ctrl),
      ),
    );
  }
}
