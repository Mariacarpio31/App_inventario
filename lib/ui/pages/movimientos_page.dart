import 'package:material_ui/material_ui.dart';

import '../../core/theme/spacing.dart';
import '../../data/mock/mock_data.dart';
import '../../data/models/enums.dart';
import '../organisms/estado_view.dart';
import '../organisms/movimiento_card.dart';
import '../templates/lista_template.dart';

class MovimientosPage extends StatefulWidget {
  const MovimientosPage({super.key});

  @override
  State<MovimientosPage> createState() => _MovimientosPageState();
}

class _MovimientosPageState extends State<MovimientosPage> {
  TipoMovimiento _tipo = TipoMovimiento.entrada;

  @override
  Widget build(BuildContext context) {
    final lista = movimientosMock.where((m) => m.tipo == _tipo).toList();
    return ListaTemplate(
      title: 'Movimientos',
      top: SizedBox(
        width: double.infinity,
        child: SegmentedButton<TipoMovimiento>(
          segments: const [
            ButtonSegment(
              value: TipoMovimiento.entrada,
              icon: Icon(Icons.add_circle_outline),
              label: Text('Entradas'),
            ),
            ButtonSegment(
              value: TipoMovimiento.salida,
              icon: Icon(Icons.remove_circle_outline),
              label: Text('Salidas'),
            ),
          ],
          selected: {_tipo},
          onSelectionChanged: (s) => setState(() => _tipo = s.first),
        ),
      ),
      body: lista.isEmpty
          ? const EstadoView.vacio(
              title: 'Sin movimientos',
              message: 'No hay movimientos de este tipo.',
            )
          : ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: Spacing.lg),
              itemCount: lista.length,
              separatorBuilder: (_, _) => const SizedBox(height: Spacing.sm),
              itemBuilder: (context, i) => MovimientoCard(movimiento: lista[i]),
            ),
    );
  }
}
