import 'package:material_ui/material_ui.dart';

import '../../core/theme/spacing.dart';
import '../../core/utils/formatters.dart';
import '../../data/models/enums.dart';
import '../../data/models/movimiento.dart';
import '../atoms/status_badge.dart';

/// Organismo "Tarjeta de movimiento" de Figma.
class MovimientoCard extends StatelessWidget {
  const MovimientoCard({super.key, required this.movimiento, this.onTap});

  final Movimiento movimiento;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final m = movimiento;
    final esEntrada = m.tipo == TipoMovimiento.entrada;
    return Card.filled(
      margin: EdgeInsets.zero,
      color: cs.surfaceContainerLow,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(Spacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: Spacing.sm,
            children: [
              Row(
                spacing: Spacing.sm,
                children: [
                  StatusBadge.movimiento(m.tipo),
                  Expanded(
                    child: Text(
                      m.producto.nombre,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleMedium,
                    ),
                  ),
                  Text(
                    m.cantidadConSigno,
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: esEntrada ? cs.primary : cs.secondary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              Text(
                '${m.producto.codigo} · ${formatFecha(m.fecha)}',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: cs.onSurfaceVariant,
                ),
              ),
              if (m.observaciones != null)
                Text(
                  m.observaciones!,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: cs.onSurfaceVariant,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
