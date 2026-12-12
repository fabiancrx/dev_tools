import 'package:dash_tools/l10n/l10n.dart';
import 'package:dash_tools/tools/clipboard_service.dart';
import 'package:dash_tools/tools/unix_timestamp/unix_timestamp.dart';
import 'package:dash_tools/tools/unix_timestamp/unix_timestamp_controller.dart';
import 'package:dash_tools/tools/unix_timestamp/unix_timestamp_l10n.dart';
import 'package:dash_tools/widgets/clear_text.dart';
import 'package:dash_tools/widgets/copy_button.dart';
import 'package:dash_tools/widgets/copyable_value.dart';
import 'package:dash_tools/widgets/error_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class UnixTimestampScreen extends StatefulWidget {
  const UnixTimestampScreen({super.key, this.initialInput});

  /// Text to open with instead of the saved input or the sample.
  final String? initialInput;

  @override
  State<UnixTimestampScreen> createState() => _UnixTimestampScreenState();
}

class _UnixTimestampScreenState extends State<UnixTimestampScreen> {
  final _controller = UnixTimestampController();
  late final _tsTec = TextEditingController();
  late final _dtTec = TextEditingController();
  late final _tsFocus = FocusNode();
  late final _dtFocus = FocusNode();

  @override
  void initState() {
    super.initState();
    _tsTec.addListener(() {
      if (_tsFocus.hasFocus) _controller.setTimestamp(_tsTec.text);
    });
    _dtTec.addListener(() {
      if (_dtFocus.hasFocus) _controller.setDatetime(_dtTec.text);
    });
    _controller.addListener(_syncFromController);
    _syncFromController();
    if (widget.initialInput case final input?) _controller.setTimestamp(normalizeToSeconds(input));
  }

  void _syncFromController() {
    if (!_tsFocus.hasFocus && _tsTec.text != _controller.timestampText) {
      _tsTec.text = _controller.timestampText;
    }
    if (!_dtFocus.hasFocus && _dtTec.text != _controller.datetimeText) {
      _dtTec.text = _controller.datetimeText;
    }
  }

  @override
  void dispose() {
    _tsTec.dispose();
    _dtTec.dispose();
    _tsFocus.dispose();
    _dtFocus.dispose();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _tsTec,
                    focusNode: _tsFocus,
                    keyboardType: TextInputType.number,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    decoration: InputDecoration(
                      labelText: context.l10n.timestampInput,
                      suffixIcon: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          ClearTextIcon(controller: _tsTec, focusNode: _tsFocus),
                          CopyButton(showText: false, copyCallback: () => pasteContentToClipboard(_tsTec.text)),
                        ],
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: FilledButton.icon(
                    onPressed: _controller.useNow,
                    icon: const Icon(Icons.access_time),
                    label: Text(context.l10n.timestampNow),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _dtTec,
              focusNode: _dtFocus,
              decoration: InputDecoration(
                labelText: context.l10n.timestampDate,
                hintText: '2024-01-01T00:00:00.000Z',
                suffixIcon: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ClearTextIcon(controller: _dtTec, focusNode: _dtFocus),
                    CopyButton(showText: false, copyCallback: () => pasteContentToClipboard(_dtTec.text)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            ListenableBuilder(
              listenable: _controller,
              builder: (_, _) {
                if (_controller.error case final error?) return ErrorText(context.l10n.timestampError(error));
                final c = _controller.conversion;
                if (c == null) return const SizedBox.shrink();
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CopyableValue(label: 'UTC', value: c.iso8601Utc),
                            const Divider(height: 16),
                            CopyableValue(label: 'Local', value: c.iso8601Local),
                            const Divider(height: 16),
                            CopyableValue(label: 'RFC 3339', value: c.rfc3339),
                            const Divider(height: 16),
                            CopyableValue(label: 'ISO 9075', value: c.iso9075),
                            const Divider(height: 16),
                            CopyableValue(label: 'RFC 7231', value: c.rfc7231),
                            const Divider(height: 16),
                            CopyableValue(label: context.l10n.timestampMilliseconds, value: c.milliseconds.toString()),
                            const Divider(height: 16),
                            CopyableValue(label: context.l10n.timestampRelative, value: context.l10n.relativeTime(c.relative)),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              context.l10n.worldClocks,
                              style: Theme.of(
                                context,
                              ).textTheme.labelLarge?.copyWith(color: Theme.of(context).colorScheme.primary),
                            ),
                            const Divider(height: 16),
                            for (final (i, zone) in c.zones.indexed) ...[
                              if (i > 0) const Divider(height: 16),
                              CopyableValue(label: context.l10n.zoneName(zone.label), value: zone.formatted),
                            ],
                          ],
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
