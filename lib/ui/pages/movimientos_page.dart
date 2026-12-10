import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../core/theme/spacing.dart';
import '../../data/models/enums.dart';
import '../../state/movimientos_provider.dart';
import '../organisms/carga_view.dart';
import '../organisms/estado_view.dart';
import '../organisms/movimiento_card.dart';
import '../templates/lista_template.dart';

class MovimientosPage extends StatelessWidget {
  const MovimientosPage({super.key});

  @override
  Widget build(BuildContext context) {
    final movimientos = context.watch<MovimientosProvider>();
    final lista = movimientos.filtrados;

    return ListaTemplate(
      title: 'Movimientos',
      top: SizedBox(
        width: double.infinity,
        child: SegmentedButton<TipoMovimiento>(
          segments: const [
            ButtonSegment(
              value: TipoMovimiento.entrada,
              label: Text('Entradas'),
            ),
            ButtonSegment(value: TipoMovimiento.salida, label: Text('Salidas')),
          ],
          selected: {movimientos.filtroTipo},
          showSelectedIcon: false,
          onSelectionChanged: (s) => movimientos.filtrarPorTipo(s.first),
        ),
      ),
      body: CargaView(
        estado: movimientos.estadoCarga,
        error: movimientos.error,
        onReintentar: movimientos.cargar,
        datos: () => lista.isEmpty
            ? const EstadoView.vacio(
                title: 'Sin movimientos',
                message: 'No hay movimientos de este tipo.',
              )
            : ListView.separated(
                padding: const EdgeInsets.fromLTRB(
                  Spacing.lg,
                  0,
                  Spacing.lg,
                  Spacing.lg,
                ),
                itemCount: lista.length,
                separatorBuilder: (_, _) => const SizedBox(height: Spacing.md),
                itemBuilder: (context, i) =>
                    MovimientoCard(movimiento: lista[i]),
              ),
      ),
    );
  }
}
