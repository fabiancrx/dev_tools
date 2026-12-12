import 'dart:ui';

import 'package:dash_tools/common/app_theme.dart';
import 'package:dash_tools/previews.dart';
import 'package:flutter/material.dart';

class FlexActionBar extends StatelessWidget {
  final List<Widget> children;

  const FlexActionBar({super.key, required this.children});

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints.tightFor(height: 48),
      child: Padding(
        padding: AppSpacing.actionBarInsets,
        // Scrolls when the pane is too narrow. IntrinsicWidth keeps Spacers
        // working when it isn't.
        child: LayoutBuilder(
          builder: (context, constraints) => ScrollConfiguration(
            behavior: ScrollConfiguration.of(context).copyWith(scrollbars: false, dragDevices: PointerDeviceKind.values.toSet()),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: ConstrainedBox(
                constraints: BoxConstraints(minWidth: constraints.maxWidth),
                child: IntrinsicWidth(child: Row(children: children)),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

@MultiBrightnessPreview(name: 'FlexActionBar')
Widget flexActionBarPreview() => FlexActionBar(
  children: [
    const Icon(Icons.search),
    const SizedBox(width: 8),
    const Text('Action'),
    const Spacer(),
    const Icon(Icons.settings),
  ],
);
