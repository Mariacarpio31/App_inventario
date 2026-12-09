import 'package:flutter_test/flutter_test.dart';
import 'package:inventarios_app/app.dart';
import 'package:inventarios_app/data/models/enums.dart';
import 'package:inventarios_app/ui/atoms/status_badge.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('StatusBadge muestra la etiqueta del estado', (tester) async {
    await tester.pumpWidget(
      MaterialApp(home: Scaffold(body: StatusBadge.stock(EstadoStock.agotado))),
    );
    expect(find.text('Agotado'), findsOneWidget);
  });

  testWidgets('la galería muestra los átomos y las moléculas', (tester) async {
    await tester.pumpWidget(const App());
    expect(find.text('Galería de diseño'), findsOneWidget);
    expect(find.text('Átomos · Botón'), findsOneWidget);

    // El filtro cambia de opción al tocar un chip.
    await tester.drag(find.byType(ListView), const Offset(0, -600));
    await tester.pumpAndSettle();
    final chipFinder = find.widgetWithText(FilterChip, 'Stock bajo');
    await tester.ensureVisible(chipFinder);
    await tester.tap(chipFinder);
    await tester.pumpAndSettle();
    final chip = tester.widget<FilterChip>(chipFinder);
    expect(chip.selected, isTrue);
  });
}
