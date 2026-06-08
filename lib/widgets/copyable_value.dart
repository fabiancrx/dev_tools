import 'package:dash_tools/tools/clipboard_service.dart';
import 'package:dash_tools/widgets/copy_button.dart';
import 'package:flutter/material.dart';

/// A labeled value row with a monospace value and an inline copy button.
///
/// Two visual modes:
/// - Default (flat): fixed-width label column, value, copy button. Use inside
///   a [Card] or any container that already provides the visual grouping.
/// - [decorated]: wraps the value in an [InputDecorator] with a floating label,
///   matching the visual style of a text field. Use when each value stands alone.
class CopyableValue extends StatelessWidget {
  final String label;
  final String value;

  /// When true, wraps the value in an [InputDecorator] with a floating label.
  final bool decorated;

  /// Width of the label column in flat mode. Ignored when [decorated] is true.
  final double labelWidth;

  const CopyableValue({
    super.key,
    required this.label,
    required this.value,
    this.decorated = false,
    this.labelWidth = 100,
  });

  @override
  Widget build(BuildContext context) {
    return decorated ? _decoratedLayout(context) : _flatLayout(context);
  }

  Widget _decoratedLayout(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: InputDecorator(
            decoration: InputDecoration(labelText: label),
            child: SelectableText(
              value,
              style: const TextStyle(fontFamily: 'monospace'),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          child: CopyButton(
            showText: false,
            copyCallback: () => pasteContentToClipboard(value),
          ),
        ),
      ],
    );
  }

  Widget _flatLayout(BuildContext context) {
    return Row(
      children: [
        SizedBox(
          width: labelWidth,
          child: Text(label, style: Theme.of(context).textTheme.labelLarge),
        ),
        Expanded(
          child: SelectableText(
            value,
            style: const TextStyle(fontFamily: 'monospace'),
          ),
        ),
        CopyButton(
          showText: false,
          copyCallback: () => pasteContentToClipboard(value),
        ),
      ],
    );
  }
}
