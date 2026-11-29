import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ui_kit/ui_kit.dart';

void main() {
  Future<void> pump(WidgetTester tester, Widget child) => tester.pumpWidget(
    MaterialApp(home: Scaffold(body: Center(child: SizedBox(width: 320, child: child)))),
  );

  testWidgets('the picked pill takes the given colour', (tester) async {
    await pump(
      tester,
      CustomSegmentedControl<int>(
        segments: const [CustomSegment(value: 0, label: 'Off'), CustomSegment(value: 1, label: 'All')],
        selected: 1,
        selectedColor: Colors.blue,
        onChanged: (_) {},
      ),
    );
    final fills = tester.widgetList<Material>(find.descendant(of: find.byType(CustomSegmentButton), matching: find.byType(Material)));
    expect(fills.map((m) => m.color), contains(Colors.blue));
  });

  testWidgets('fitLabels gives a long label more room than a short one', (tester) async {
    await pump(
      tester,
      CustomSegmentedControl<int>(
        segments: const [CustomSegment(value: 0, label: 'Off'), CustomSegment(value: 1, label: 'A summary')],
        selected: 0,
        fitLabels: true,
      ),
    );
    final short = tester.getSize(find.byType(CustomSegmentButton).first).width;
    final long = tester.getSize(find.byType(CustomSegmentButton).last).width;
    expect(long, greaterThan(short));
  });
}
