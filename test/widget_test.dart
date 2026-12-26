import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:my_wardrobe/main.dart';
import 'package:my_wardrobe/utils/fengshui_helper.dart';

void main() {
  testWidgets('MyWardrobe renders Login and toggles theme', (tester) async {
    await tester.pumpWidget(const MyWardrobeApp());
    await tester.pump();

    expect(find.text('MyWardrobe'), findsOneWidget);
    expect(find.text('Welcome Back!'), findsOneWidget);
    expect(find.text('Login'), findsOneWidget);

    // Toggle dark mode from top-right icon button
    await tester.tap(find.byIcon(Icons.dark_mode_outlined));
    await tester.pump();

    expect(find.byIcon(Icons.light_mode_outlined), findsOneWidget);
  });

  test('FengShuiHelper returns daily recommendation for every weekday', () {
    for (int day = 1; day <= 7; day++) {
      final rec = FengShuiHelper.forDate(DateTime(2026, 12, day));
      expect(rec.luckyColors.length, 4);
      expect(rec.minimizeColors.length, 2);
      expect(rec.stylingTip.isNotEmpty, true);
    }
  });
}
