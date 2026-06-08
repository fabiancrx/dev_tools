import 'package:flutter/material.dart';

/// Displays [message] in error colour below an editor or input field.
/// Renders nothing when [message] is empty, so callers can use it
/// unconditionally without their own empty-check.
class ErrorText extends StatelessWidget {
  final String message;

  const ErrorText(this.message, {super.key});

  @override
  Widget build(BuildContext context) {
    if (message.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(top: 4),
      child: Text(
        message,
        style: TextStyle(color: Theme.of(context).colorScheme.error, fontSize: 12),
      ),
    );
  }
}
