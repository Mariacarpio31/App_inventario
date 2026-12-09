import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/spacing.dart';
import '../../core/utils/formatters.dart';
import '../../data/mock/mock_data.dart';
import '../atoms/app_button.dart';
import '../atoms/status_badge.dart';
import '../molecules/app_snack_bar.dart';
import '../organisms/estado_view.dart';
import '../organisms/movimiento_card.dart';

class ProductoDetallePage extends StatelessWidget {
  const ProductoDetallePage({super.key, required this.id});

  final int? id;

  @override
  Widget build(BuildContext context) {
    final producto = productoPorId(id);
    if (producto == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Detalle del producto')),
        body: const EstadoView.error(
          title: 'Producto no encontrado',
          message: 'Puede que haya sido eliminado.',
          actionLabel: null,
        ),
      );
    }
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final movimientos = movimientosDe(producto.id);

    Widget dato(String etiqueta, String valor) => Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 120,
          child: Text(
            etiqueta,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: cs.onSurfaceVariant,
            ),
          ),
        ),
        Expanded(child: Text(valor, style: theme.textTheme.bodyLarge)),
      ],
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detalle del producto'),
        actions: [
          IconButton(
            tooltip: 'Editar',
            icon: const Icon(Icons.edit),
            onPressed: () => context.push('/productos/${producto.id}/editar'),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(Spacing.lg),
        children: [
          Text(
            producto.codigo,
            style: theme.textTheme.labelLarge?.copyWith(
              color: cs.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: Spacing.xs),
          Text(producto.nombre, style: theme.textTheme.headlineSmall),
          const SizedBox(height: Spacing.md),
          Align(
            alignment: Alignment.centerLeft,
            child: StatusBadge.stock(producto.estadoStock),
          ),
          const SizedBox(height: Spacing.xl),
          Column(
            spacing: Spacing.md,
            children: [
              dato('Categoría', producto.categoria.nombre),
              dato('Precio', formatMoneda(producto.precio)),
              dato('Stock', '${producto.stock} ${producto.unidad}'),
              dato(
                'Stock mínimo',
                '${producto.stockMinimo} ${producto.unidad}',
              ),
              dato('Descripción', producto.descripcion ?? '—'),
            ],
          ),
          const SizedBox(height: Spacing.xl),
          Text('Movimientos', style: theme.textTheme.titleLarge),
          const SizedBox(height: Spacing.md),
          if (movimientos.isEmpty)
            Text(
              'Este producto aún no tiene movimientos.',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: cs.onSurfaceVariant,
              ),
            )
          else
            Column(
              spacing: Spacing.sm,
              children: [
                for (final m in movimientos) MovimientoCard(movimiento: m),
              ],
            ),
          const SizedBox(height: Spacing.xl),
          AppButton(
            label: 'Registrar movimiento',
            icon: Icons.swap_horiz,
            style: AppButtonStyle.tonal,
            onPressed: () => showAppSnackBar(
              context,
              'Movimiento registrado (demo)',
              actionLabel: 'Deshacer',
            ),
          ),
        ],
      ),
    );
  }
}
