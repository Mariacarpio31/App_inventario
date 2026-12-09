import 'package:material_ui/material_ui.dart';

import '../../core/theme/spacing.dart';
import '../../data/models/enums.dart';
import '../atoms/app_button.dart';
import '../atoms/app_text_field.dart';
import '../atoms/status_badge.dart';
import '../molecules/app_snack_bar.dart';
import '../molecules/filter_chips_row.dart';
import '../molecules/search_field.dart';

/// Catálogo vivo de componentes, en el orden de Atomic Design.
/// Sirve para comparar la app con el archivo de Figma.
class GaleriaPage extends StatefulWidget {
  const GaleriaPage({super.key});

  @override
  State<GaleriaPage> createState() => _GaleriaPageState();
}

class _GaleriaPageState extends State<GaleriaPage> {
  EstadoStock? _filtro;

  Widget _seccion(String titulo, Widget hijo) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    spacing: Spacing.md,
    children: [
      Text(titulo, style: Theme.of(context).textTheme.titleLarge),
      hijo,
    ],
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Galería de diseño')),
      body: ListView(
        padding: const EdgeInsets.all(Spacing.lg),
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: Spacing.xxl,
            children: [
              _seccion(
                'Átomos · Botón',
                Wrap(
                  spacing: Spacing.sm,
                  runSpacing: Spacing.sm,
                  children: [
                    for (final s in AppButtonStyle.values) ...[
                      AppButton(label: s.name, style: s, onPressed: () {}),
                      AppButton(label: s.name, style: s, onPressed: null),
                    ],
                    AppButton(
                      label: 'Con icono',
                      icon: Icons.add,
                      onPressed: () {},
                    ),
                  ],
                ),
              ),
              _seccion(
                'Átomos · Badge de estado',
                Wrap(
                  spacing: Spacing.sm,
                  runSpacing: Spacing.sm,
                  children: [
                    for (final e in EstadoStock.values) StatusBadge.stock(e),
                    for (final t in TipoMovimiento.values)
                      StatusBadge.movimiento(t),
                  ],
                ),
              ),
              _seccion(
                'Átomos · Campo de texto',
                const AppTextField(
                  label: 'Nombre del producto',
                  helper: 'Texto de ayuda',
                ),
              ),
              _seccion(
                'Moléculas · Barra de búsqueda',
                const SearchField(hint: 'Buscar producto'),
              ),
              _seccion(
                'Moléculas · Fila de filtros',
                FilterChipsRow<EstadoStock?>(
                  options: const {
                    null: 'Todos',
                    EstadoStock.disponible: 'Disponibles',
                    EstadoStock.bajo: 'Stock bajo',
                    EstadoStock.agotado: 'Agotados',
                  },
                  selected: _filtro,
                  onSelected: (v) => setState(() => _filtro = v),
                ),
              ),
              _seccion(
                'Moléculas · Snackbar',
                AppButton(
                  label: 'Mostrar snackbar',
                  style: AppButtonStyle.tonal,
                  onPressed: () => showAppSnackBar(
                    context,
                    'Producto guardado',
                    actionLabel: 'Deshacer',
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
