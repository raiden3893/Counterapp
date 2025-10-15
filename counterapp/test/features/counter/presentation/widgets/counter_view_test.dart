import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:counterapp/features/counter/presentation/pages/counter_page.dart';

void main() {
  Widget appUnderTest() => const MaterialApp(home: CounterPage());

  testWidgets('tocar + incrementa el contador en pantalla', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(appUnderTest());
    expect(find.text('0'), findsOneWidget);

    // Tap al FAB de incrementar (icono add)
    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();

    expect(find.text('1'), findsOneWidget);
  });

  testWidgets('reset vuelve a 0 desde >0', (WidgetTester tester) async {
    await tester.pumpWidget(appUnderTest());

    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();
    expect(find.text('1'), findsOneWidget);

    // Reset desde AppBar action
    await tester.tap(find.byIcon(Icons.refresh));
    await tester.pump();

    expect(find.text('0'), findsOneWidget);
  });
}
