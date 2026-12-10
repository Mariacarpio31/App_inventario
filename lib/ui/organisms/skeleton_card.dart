import 'package:material_ui/material_ui.dart';

import '../../core/theme/spacing.dart';

/// Organismo "Skeleton": marcador de posición estático mientras carga una
/// lista. Replica la tarjeta de 104 px de Figma.
class SkeletonCard extends StatelessWidget {
  const SkeletonCard({super.key});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    Widget barra({double? ancho, required double alto}) => Container(
      width: ancho,
      height: alto,
      decoration: BoxDecoration(
        color: cs.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(Radii.xs),
      ),
    );
    return Card.filled(
      margin: EdgeInsets.zero,
      color: cs.surfaceContainerLow,
      child: Padding(
        padding: const EdgeInsets.all(Spacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: Spacing.md,
          children: [
            Row(
              spacing: Spacing.md,
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: cs.surfaceContainerHighest,
                    shape: BoxShape.circle,
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: Spacing.sm,
                    children: [
                      barra(ancho: double.infinity, alto: 14),
                      barra(ancho: 100, alto: 12),
                    ],
                  ),
                ),
              ],
            ),
            barra(ancho: 120, alto: 12),
          ],
        ),
      ),
    );
  }
}
