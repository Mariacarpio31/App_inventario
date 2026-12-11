import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/spacing.dart';
import '../../data/mock/mock_data.dart';
import '../../data/models/enums.dart';
import '../molecules/filter_chips_row.dart';
import '../molecules/search_field.dart';
import '../organisms/estado_view.dart';
import '../organisms/producto_card.dart';
import '../templates/lista_template.dart';

class ProductosPage extends StatefulWidget {
  const ProductosPage({super.key});

  @override
  State<ProductosPage> createState() => _ProductosPageState();
}

class _ProductosPageState extends State<ProductosPage> {
  String _query = '';
  EstadoStock? _estado; // null = Todos
  int? _categoriaId; // null = Todas

  Future<void> _abrirFiltroCategorias() async {
    final seleccion = await showModalBottomSheet<int>(
      context: context,
      showDragHandle: true,
      builder: (context) => SafeArea(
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
              Text(
                'Filtrar por categoría',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: Spacing.md),
              Wrap(
                spacing: Spacing.sm,
                runSpacing: Spacing.sm,
                children: [
                  FilterChip(
                    label: const Text('Todas'),
                    selected: _categoriaId == null,
                    onSelected: (_) => Navigator.pop(context, 0),
                  ),
                  for (final categoria in categoriasMock)
                    FilterChip(
                      label: Text(categoria.nombre),
                      selected: _categoriaId == categoria.id,
                      onSelected: (_) => Navigator.pop(context, categoria.id),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
    if (seleccion == null) return;
    setState(() => _categoriaId = seleccion == 0 ? null : seleccion);
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final q = _query.trim().toLowerCase();
    final productos = productosMock.where((p) {
      final coincideEstado = _estado == null || p.estadoStock == _estado;
      final coincideCategoria =
          _categoriaId == null || p.categoria.id == _categoriaId;
      final coincideTexto =
          q.isEmpty ||
          p.nombre.toLowerCase().contains(q) ||
          p.codigo.toLowerCase().contains(q);
      return coincideEstado && coincideCategoria && coincideTexto;
    }).toList();
    final filtrando = q.isNotEmpty || _estado != null || _categoriaId != null;

    return ListaTemplate(
      title: 'Productos',
      actions: [
        IconButton(
          tooltip: 'Filtrar por categoría',
          onPressed: _abrirFiltroCategorias,
          icon: Badge(
            isLabelVisible: _categoriaId != null,
            child: const Icon(Icons.filter_list),
          ),
        ),
      ],
      top: Column(
        spacing: Spacing.md,
        children: [
          SearchField(
            hint: 'Buscar por nombre o código',
            onChanged: (v) => setState(() => _query = v),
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
              selected: _estado,
              onSelected: (v) => setState(() => _estado = v),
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
      body: productos.isEmpty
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
              padding: const EdgeInsets.fromLTRB(Spacing.lg, 0, Spacing.lg, 88),
              itemCount: productos.length,
              separatorBuilder: (_, _) => const SizedBox(height: Spacing.md),
              itemBuilder: (context, i) => ProductoCard(
                producto: productos[i],
                onTap: () => context.push('/productos/${productos[i].id}'),
              ),
            ),
    );
  }
}
