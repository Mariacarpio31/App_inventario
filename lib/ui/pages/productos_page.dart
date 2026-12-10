import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../core/theme/spacing.dart';
import '../../data/models/enums.dart';
import '../../state/carga_notifier.dart';
import '../../state/categorias_provider.dart';
import '../../state/productos_provider.dart';
import '../molecules/filter_chips_row.dart';
import '../molecules/search_field.dart';
import '../organisms/carga_view.dart';
import '../organisms/estado_view.dart';
import '../organisms/producto_card.dart';
import '../templates/lista_template.dart';

/// Ya no guarda estado propio: la búsqueda, los filtros y los datos viven
/// en ProductosProvider. `watch` reconstruye la pantalla cuando cambian;
/// `read` solo llama a un método sin suscribirse.
class ProductosPage extends StatelessWidget {
  const ProductosPage({super.key});

  Future<void> _abrirFiltroCategorias(BuildContext context) async {
    final productos = context.read<ProductosProvider>();
    final seleccion = await showModalBottomSheet<int>(
      context: context,
      showDragHandle: true,
      builder: (_) =>
          _FiltroCategoriasSheet(seleccionada: productos.filtroCategoriaId),
    );
    if (seleccion == null) return;
    productos.filtrarPorCategoria(seleccion == 0 ? null : seleccion);
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final productos = context.watch<ProductosProvider>();
    final lista = productos.filtrados;
    final filtrando =
        productos.query.trim().isNotEmpty ||
        productos.filtroEstado != null ||
        productos.filtroCategoriaId != null;

    return ListaTemplate(
      title: 'Productos',
      actions: [
        IconButton(
          tooltip: 'Filtrar por categoría',
          onPressed: () => _abrirFiltroCategorias(context),
          icon: Badge(
            isLabelVisible: productos.filtroCategoriaId != null,
            child: const Icon(Icons.filter_list),
          ),
        ),
      ],
      top: Column(
        spacing: Spacing.md,
        children: [
          SearchField(
            hint: 'Buscar por nombre o código',
            onChanged: productos.buscar,
          ),
          Align(
            alignment: Alignment.centerLeft,
            child: FilterChipsRow<EstadoStock?>(
              options: const {
                null: 'Todos',
                EstadoStock.disponible: 'Disponibles',
                EstadoStock.bajo: 'Stock bajo',
                EstadoStock.agotado: 'Agotados',
              },
              selected: productos.filtroEstado,
              onSelected: productos.filtrarPorEstado,
            ),
          ),
        ],
      ),
      fab: FloatingActionButton.extended(
        onPressed: () => context.push('/productos/nuevo'),
        tooltip: 'Agregar',
        backgroundColor: cs.primaryContainer,
        foregroundColor: cs.onPrimaryContainer,
        icon: const Icon(Icons.add),
        label: const Text('Agregar'),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(Radii.lg),
        ),
      ),
      body: CargaView(
        estado: productos.estadoCarga,
        error: productos.error,
        onReintentar: productos.cargar,
        datos: () => lista.isEmpty
            ? (filtrando
                  ? const EstadoView.vacio(
                      title: 'Sin resultados',
                      message:
                          'Ningún producto coincide con la búsqueda o los '
                          'filtros.',
                    )
                  : EstadoView.vacio(
                      title: 'Aún no hay productos',
                      message: 'Cuando registres el primero, aparecerá aquí.',
                      actionLabel: 'Crear producto',
                      actionIcon: Icons.add,
                      onAction: () => context.push('/productos/nuevo'),
                    ))
            : ListView.separated(
                padding: const EdgeInsets.fromLTRB(
                  Spacing.lg,
                  0,
                  Spacing.lg,
                  88,
                ),
                itemCount: lista.length,
                separatorBuilder: (_, _) => const SizedBox(height: Spacing.md),
                itemBuilder: (context, i) => ProductoCard(
                  producto: lista[i],
                  onTap: () => context.push('/productos/${lista[i].id}'),
                ),
              ),
      ),
    );
  }
}

/// Hoja inferior "Filtrar por categoría". Usa CategoriasProvider para no
/// depender de los datos falsos directamente desde la página.
class _FiltroCategoriasSheet extends StatelessWidget {
  const _FiltroCategoriasSheet({this.seleccionada});

  final int? seleccionada;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final categorias = context.watch<CategoriasProvider>();
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          Spacing.lg,
          0,
          Spacing.lg,
          Spacing.lg,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Filtrar por categoría', style: theme.textTheme.titleLarge),
            const SizedBox(height: Spacing.md),
            switch (categorias.estadoCarga) {
              EstadoCarga.cargando => const Center(
                child: Padding(
                  padding: EdgeInsets.all(Spacing.lg),
                  child: CircularProgressIndicator(),
                ),
              ),
              EstadoCarga.error => Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: Spacing.sm,
                children: [
                  Text(
                    categorias.error ?? 'No pudimos cargar las categorías.',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.error,
                    ),
                  ),
                  TextButton(
                    onPressed: categorias.cargar,
                    child: const Text('Reintentar'),
                  ),
                ],
              ),
              EstadoCarga.datos => Wrap(
                spacing: Spacing.sm,
                runSpacing: Spacing.sm,
                children: [
                  FilterChip(
                    label: const Text('Todas'),
                    selected: seleccionada == null,
                    onSelected: (_) => Navigator.pop(context, 0),
                  ),
                  for (final categoria in categorias.items)
                    FilterChip(
                      label: Text(categoria.nombre),
                      selected: seleccionada == categoria.id,
                      onSelected: (_) => Navigator.pop(context, categoria.id),
                    ),
                ],
              ),
            },
          ],
        ),
      ),
    );
  }
}
