import 'package:material_ui/material_ui.dart';

import '../../core/theme/spacing.dart';
import '../atoms/app_button.dart';

/// Organismo "Vista de estado": lista vacía o error, con acción opcional.
class EstadoView extends StatelessWidget {
  const EstadoView({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
    this.actionLabel,
    this.onAction,
    this.actionIcon,
    this.esError = false,
  });

  const EstadoView.vacio({
    super.key,
    this.title = 'Sin resultados',
    this.message = 'No hay elementos que coincidan con tu búsqueda.',
    this.actionLabel,
    this.onAction,
    this.actionIcon,
  }) : icon = Icons.inventory_2_outlined,
       esError = false;

  const EstadoView.error({
    super.key,
    this.title = 'No pudimos cargar los datos',
    this.message =
        'Revisa tu conexión o espera un minuto: el servidor puede estar '
        'despertando.',
    this.actionLabel = 'Reintentar',
    this.onAction,
    this.actionIcon = Icons.refresh,
  }) : icon = Icons.error_outline,
       esError = true;

  final IconData icon;
  final String title;
  final String message;
  final String? actionLabel;
  final VoidCallback? onAction;
  final IconData? actionIcon;
  final bool esError;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(Spacing.xxl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: Spacing.md,
          children: [
            Icon(
              icon,
              size: 64,
              color: esError ? cs.error : cs.onSurfaceVariant,
            ),
            Text(
              title,
              textAlign: TextAlign.center,
              style: theme.textTheme.titleLarge,
            ),
            Text(
              message,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: cs.onSurfaceVariant,
              ),
            ),
            if (actionLabel != null) ...[
              const SizedBox(height: Spacing.xs),
              AppButton(
                label: actionLabel!,
                icon: actionIcon,
                onPressed: onAction,
                style: esError ? AppButtonStyle.filled : AppButtonStyle.tonal,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
