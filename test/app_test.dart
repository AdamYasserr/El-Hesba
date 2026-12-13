import 'package:al_hesba/app.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

Future<void> pumpApp(WidgetTester tester, Size size) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    const ProviderScope(child: AlHesbaApp(useGoogleFonts: false)),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('opens in Arabic, right to left, on Home', (tester) async {
    await pumpApp(tester, const Size(390, 844));

    expect(find.text('الفائض هذا الشهر'), findsOneWidget);
    final direction = Directionality.of(
      tester.element(find.byType(Scaffold).first),
    );
    expect(direction, TextDirection.rtl);
  });

  testWidgets('phone uses bottom navigation and switches tabs', (tester) async {
    await pumpApp(tester, const Size(390, 844));

    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.byType(NavigationRail), findsNothing);

    await tester.tap(find.text('الأهداف'));
    await tester.pumpAndSettle();
    expect(find.text('أضف هدفك الأول للادخار.'), findsOneWidget);
  });

  testWidgets('laptop uses an extended sidebar', (tester) async {
    await pumpApp(tester, const Size(1440, 900));

    expect(find.byType(NavigationBar), findsNothing);
    final rail = tester.widget<NavigationRail>(find.byType(NavigationRail));
    expect(rail.extended, isTrue);
  });

  testWidgets('language switch changes to English, left to right', (
    tester,
  ) async {
    await pumpApp(tester, const Size(390, 844));

    await tester.tap(find.text('English'));
    await tester.pumpAndSettle();

    expect(find.text('Surplus this month'), findsOneWidget);
    final direction = Directionality.of(
      tester.element(find.byType(Scaffold).first),
    );
    expect(direction, TextDirection.ltr);
  });
}
