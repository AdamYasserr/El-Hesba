import 'package:al_hesba/app.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

Future<void> pumpPhone(
  WidgetTester tester, {
  bool reducedMotion = false,
}) async {
  tester.view.physicalSize = const Size(390, 844);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  if (reducedMotion) {
    tester.platformDispatcher.accessibilityFeaturesTestValue =
        const FakeAccessibilityFeatures(disableAnimations: true);
    addTearDown(tester.platformDispatcher.clearAccessibilityFeaturesTestValue);
  }
  await tester.pumpWidget(
    const ProviderScope(child: AlHesbaApp(useGoogleFonts: false)),
  );
}

void main() {
  testWidgets('intro shows wordmark and tagline, then reveals Home', (
    tester,
  ) async {
    await pumpPhone(tester);
    await tester.pump(const Duration(milliseconds: 1600));

    expect(find.text('حسبتك صح، وخطوتك الجاية واضحة'), findsOneWidget);
    expect(find.text('تخطي'), findsOneWidget);

    await tester.pumpAndSettle();
    expect(find.text('تخطي'), findsNothing);
    expect(find.text('الفائض هذا الشهر'), findsOneWidget);
  });

  testWidgets('Skip ends the intro early', (tester) async {
    await pumpPhone(tester);
    await tester.pump(const Duration(milliseconds: 300));

    await tester.tap(find.text('تخطي'));
    await tester.pump();
    // The fade-out takes about 380ms, far less than the full 2.5s.
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('تخطي'), findsNothing);
  });

  testWidgets('reduced motion shortens the intro', (tester) async {
    await pumpPhone(tester, reducedMotion: true);
    await tester.pump(const Duration(milliseconds: 10));
    // Final frame is shown straight away.
    expect(find.text('حسبتك صح، وخطوتك الجاية واضحة'), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 1300));
    await tester.pump();
    expect(find.text('تخطي'), findsNothing);
  });
}
