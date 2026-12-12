import 'package:dash_tools/widgets/flex_action_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

// Panes can be dragged down to 200px and translated labels vary in length, so
// no toolbar can assume its controls fit.
void main() {
  Future<void> pumpBar(WidgetTester tester, double width, List<Widget> children) => tester.pumpWidget(
    MaterialApp(
      home: Align(
        alignment: Alignment.topLeft,
        child: SizedBox(width: width, child: FlexActionBar(children: children)),
      ),
    ),
  );

  testWidgets('controls that do not fit are reachable by scrolling', (tester) async {
    await pumpBar(tester, 200, const [SizedBox(width: 300), Icon(Icons.save)]);
    expect(tester.takeException(), isNull);
    expect(tester.getRect(find.byIcon(Icons.save)).left, greaterThan(200));

    await tester.drag(find.byType(FlexActionBar), const Offset(-300, 0));
    await tester.pump();
    expect(tester.getRect(find.byIcon(Icons.save)).right, lessThanOrEqualTo(200));
  });

  testWidgets('a Spacer still pushes trailing controls to the edge', (tester) async {
    await pumpBar(tester, 400, const [Icon(Icons.save), Spacer(), Icon(Icons.copy)]);
    expect(tester.getRect(find.byIcon(Icons.copy)).right, 396);
  });
}
