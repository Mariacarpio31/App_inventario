import 'package:flutter_test/flutter_test.dart';
import 'package:inventarios_app/app.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('la app arranca con el tema Material 3', (tester) async {
    await tester.pumpWidget(const App());
    expect(find.text('Inventarios'), findsOneWidget);
    expect(find.text('María Fernanda Carpio'), findsOneWidget);
    expect(find.byType(FilledButton), findsNWidgets(2)); // filled y tonal
  });
}
