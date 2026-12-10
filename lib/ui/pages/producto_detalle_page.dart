import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../core/theme/spacing.dart';
import '../../core/utils/formatters.dart';
import '../../state/carga_notifier.dart';
import '../../state/movimientos_provider.dart';
import '../../state/productos_provider.dart';
import '../atoms/app_button.dart';
import '../atoms/status_badge.dart';
import '../molecules/app_snack_bar.dart';
import '../organisms/confirm_dialog.dart';
import '../organisms/estado_view.dart';
import '../organisms/movimiento_card.dart';

class ProductoDetallePage extends StatelessWidget {
  const ProductoDetallePage({super.key, required this.id});

  final int? id;

  @override
  Widget build(BuildContext context) {
    final productos = context.watch<ProductosProvider>();
    final movimientos = context.watch<MovimientosProvider>();

    if (productos.estadoCarga == EstadoCarga.cargando) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Detalle'),
          scrolledUnderElevation: 0,
          toolbarHeight: 64,
        ),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    final producto = productos.porId(id);
    if (producto == null) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Detalle'),
          scrolledUnderElevation: 0,
          toolbarHeight: 64,
        ),
        body: productos.estadoCarga == EstadoCarga.error
            ? EstadoView.error(
                message: productos.error ?? 'No pudimos cargar los datos.',
                onAction: productos.cargar,
              )
            : const EstadoView(
                icon: Icons.search_off,
                title: 'Producto no encontrado',
                message: 'Puede que haya sido eliminado.',
              ),
      );
    }

    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final delProducto = movimientos.delProducto(producto.id);

    Future<void> eliminar() async {
      final ok = await showConfirmDialog(
        context,
        title: '¿Eliminar producto?',
        message:
            'Se eliminará «${producto.nombre}». Esta acción no se puede '
            'deshacer.',
        confirmLabel: 'Eliminar',
        destructive: true,
      );
      if (!ok || !context.mounted) return;
      showAppSnackBar(context, 'Producto eliminado');
      context.pop();
    }

    Widget dato(String etiqueta, String valor) => Padding(
      padding: const EdgeInsets.symmetric(vertical: Spacing.sm),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            etiqueta,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: cs.onSurfaceVariant,
            ),
          ),
          const Spacer(),
          Flexible(
            child: Text(
              valor,
              textAlign: TextAlign.end,
              style: theme.textTheme.bodyLarge,
            ),
          ),
        ],
      ),
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detalle'),
        scrolledUnderElevation: 0,
        toolbarHeight: 64,
        actions: [
          IconButton(
            tooltip: 'Editar',
            icon: const Icon(Icons.edit_outlined),
            onPressed: () => context.push('/productos/${producto.id}/editar'),
          ),
          IconButton(
            tooltip: 'Eliminar',
            icon: const Icon(Icons.delete_outline),
            onPressed: eliminar,
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(Spacing.lg),
        children: [
          Card.filled(
            margin: EdgeInsets.zero,
            color: cs.surfaceContainerLow,
            child: Padding(
              padding: const EdgeInsets.all(Spacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: Spacing.sm,
                children: [
                  Text(
                    producto.nombre,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleLarge,
                  ),
                  Text(
                    producto.codigo,
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: cs.onSurfaceVariant,
                    ),
                  ),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: StatusBadge.stock(producto.estadoStock),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: Spacing.md),
          dato('Categoría', producto.categoria.nombre),
          dato('Precio', formatMoneda(producto.precio)),
          dato('Stock actual', '${producto.stock} uds'),
          dato('Stock mínimo', '${producto.stockMinimo} uds'),
          dato('Descripción', producto.descripcion ?? '—'),
          const SizedBox(height: Spacing.lg),
          AppButton(
            label: 'Registrar movimiento',
            icon: Icons.swap_vert,
            onPressed: () => showAppSnackBar(context, 'Movimiento registrado'),
          ),
          const SizedBox(height: Spacing.xl),
          Text('Movimientos', style: theme.textTheme.titleLarge),
          const SizedBox(height: Spacing.md),
          if (movimientos.estadoCarga == EstadoCarga.cargando)
            const Center(child: CircularProgressIndicator())
          else if (movimientos.estadoCarga == EstadoCarga.error)
            Row(
              children: [
                Expanded(
                  child: Text(
                    movimientos.error ?? 'No pudimos cargar los movimientos.',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: cs.error,
                    ),
                  ),
                ),
                TextButton(
                  onPressed: movimientos.cargar,
                  child: const Text('Reintentar'),
                ),
              ],
            )
          else if (delProducto.isEmpty)
            Text(
              'Este producto aún no tiene movimientos.',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: cs.onSurfaceVariant,
              ),
            )
          else
            Column(
              spacing: Spacing.md,
              children: [
                for (final m in delProducto) MovimientoCard(movimiento: m),
              ],
            ),
        ],
      ),
    );
  }
}
