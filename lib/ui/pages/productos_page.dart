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

  @override
  Widget build(BuildContext context) {
    final q = _query.trim().toLowerCase();
    final productos = productosMock.where((p) {
      final coincideEstado = _estado == null || p.estadoStock == _estado;
      final coincideTexto =
          q.isEmpty ||
          p.nombre.toLowerCase().contains(q) ||
          p.codigo.toLowerCase().contains(q);
      return coincideEstado && coincideTexto;
    }).toList();

    return ListaTemplate(
      title: 'Productos',
      top: Column(
        spacing: Spacing.md,
        children: [
          SearchField(
            hint: 'Buscar producto',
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
        icon: const Icon(Icons.add),
        label: const Text('Agregar'),
      ),
      body: productos.isEmpty
          ? const EstadoView.vacio(
              title: 'Sin productos',
              message: 'Ningún producto coincide con la búsqueda o el filtro.',
            )
          : ListView.separated(
              padding: const EdgeInsets.fromLTRB(Spacing.lg, 0, Spacing.lg, 88),
              itemCount: productos.length,
              separatorBuilder: (_, _) => const SizedBox(height: Spacing.sm),
              itemBuilder: (context, i) => ProductoCard(
                producto: productos[i],
                onTap: () => context.push('/productos/${productos[i].id}'),
              ),
            ),
    );
  }
}
