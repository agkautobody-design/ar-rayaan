import 'package:ar_rayaan/app/theme/widgets/scenic_background.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('ScenicScaffold fills the screen even when the body is short',
      (WidgetTester tester) async {
    await tester.binding.setSurfaceSize(const Size(375, 812));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(
      const MaterialApp(
        home: ScenicScaffold.pattern(
          body: SafeArea(
            child: SingleChildScrollView(child: Text('short')),
          ),
        ),
      ),
    );
    final Size bg = tester.getSize(find.byType(ScenicBackground));
    expect(bg.height, 812);
    expect(bg.width, 375);
  });
}
