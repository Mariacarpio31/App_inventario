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

  testWidgets('login valida, entra a Productos y el filtro funciona', (
    tester,
  ) async {
    await tester.pumpWidget(const App());
    await tester.pumpAndSettle();

    // Sin datos: el formulario no deja pasar.
    await tester.tap(find.text('Iniciar sesión'));
    await tester.pumpAndSettle();
    expect(find.text('Ingresa un correo válido'), findsOneWidget);

    await tester.enterText(
      find.byType(TextFormField).at(0),
      'maria@aitec.edu.ec',
    );
    await tester.enterText(find.byType(TextFormField).at(1), '123456');
    await tester.tap(find.text('Iniciar sesión'));
    await tester.pumpAndSettle();

    expect(find.text('Taladro percutor 650W'), findsOneWidget);
    expect(find.text('Cable eléctrico 12 AWG (rollo)'), findsOneWidget);

    // Filtro "Agotados": queda el casco y desaparece el taladro.
    await tester.tap(find.widgetWithText(FilterChip, 'Agotados'));
    await tester.pumpAndSettle();
    expect(find.text('Casco de seguridad'), findsOneWidget);
    expect(find.text('Taladro percutor 650W'), findsNothing);
  });
}
