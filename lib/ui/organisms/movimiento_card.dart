import 'package:material_ui/material_ui.dart';

import '../../core/theme/spacing.dart';
import '../../core/utils/formatters.dart';
import '../../data/models/enums.dart';
import '../../data/models/movimiento.dart';
import '../atoms/status_badge.dart';

/// Organismo "Tarjeta de movimiento" de Figma: icono del tipo, producto,
/// motivo con fecha, badge de tipo y cantidad con signo.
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
    final detalle = [
      if (m.observaciones != null) m.observaciones!,
      formatFecha(m.fecha),
    ].join(' · ');

    return Card.filled(
      margin: EdgeInsets.zero,
      color: cs.surfaceContainerLow,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(Spacing.md),
          child: Row(
            spacing: Spacing.md,
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: esEntrada
                      ? cs.primaryContainer
                      : cs.secondaryContainer,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  esEntrada ? Icons.arrow_downward : Icons.arrow_upward,
                  size: 24,
                  color: esEntrada
                      ? cs.onPrimaryContainer
                      : cs.onSecondaryContainer,
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 2,
                  children: [
                    Text(
                      m.producto.nombre,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleSmall,
                    ),
                    Row(
                      spacing: Spacing.xs,
                      children: [
                        StatusBadge.movimiento(m.tipo),
                        Flexible(
                          child: Text(
                            detalle,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: cs.onSurfaceVariant,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Text(
                m.cantidadConSigno,
                style: theme.textTheme.titleMedium?.copyWith(
                  color: esEntrada ? cs.primary : cs.onSecondaryContainer,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
