import 'package:dash_tools/previews.dart';
import 'package:flutter/material.dart';
import 'package:yaru/widgets.dart';

class CopyButton extends StatefulWidget {
  final VoidCallback copyCallback;
  final bool showText;

  const CopyButton({super.key, required this.copyCallback, this.showText = true});

  @override
  State<CopyButton> createState() => _CopyButtonState();
}

class _CopyButtonState extends State<CopyButton> {
  bool _copied = false;

  Future<void> _onTap() async {
    widget.copyCallback();
    if (_copied) return;
    setState(() => _copied = true);
    await Future.delayed(const Duration(milliseconds: 1500));
    if (mounted) setState(() => _copied = false);
  }

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: BoxConstraints.tightFor(width: widget.showText ? 96 : 48),
      child: Tooltip(
        message: _copied ? 'Copied!' : 'Copy',
        child: YaruOptionButton(
          onPressed: _onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Flexible(
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 200),
                    child: Icon(
                      _copied ? Icons.check : Icons.content_copy_outlined,
                      key: ValueKey(_copied),
                    ),
                  ),
                ),
                if (widget.showText)
                  Flexible(child: Text(_copied ? 'Copied!' : 'Copy')),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

@MultiBrightnessPreview(name: 'CopyButton · with text')
Widget copyButtonWithTextPreview() => CopyButton(copyCallback: () {});

@MultiBrightnessPreview(name: 'CopyButton · icon only')
Widget copyButtonIconOnlyPreview() => CopyButton(copyCallback: () {}, showText: false);
