import 'package:material_ui/material_ui.dart';

import '../../core/theme/spacing.dart';
import '../../data/mock/mock_data.dart';
import '../templates/lista_template.dart';

class CategoriasPage extends StatelessWidget {
  const CategoriasPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    return ListaTemplate(
      title: 'Categorías',
      body: ListView.separated(
        padding: const EdgeInsets.all(Spacing.lg),
        itemCount: categoriasMock.length,
        separatorBuilder: (_, _) => const SizedBox(height: Spacing.md),
        itemBuilder: (context, i) {
          final categoria = categoriasMock[i];
          final cantidad = productosDeCategoria(categoria.id);
          return Card.filled(
            margin: EdgeInsets.zero,
            color: cs.surfaceContainerLow,
            child: Padding(
              padding: const EdgeInsets.all(Spacing.md),
              child: Row(
                spacing: Spacing.md,
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: cs.secondaryContainer,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.category,
                      size: 24,
                      color: cs.onSecondaryContainer,
                    ),
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 2,
                      children: [
                        Text(
                          categoria.nombre,
                          style: theme.textTheme.titleMedium,
                        ),
                        Text(
                          categoria.descripcion ?? '',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: cs.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    cantidad == 1 ? '1 producto' : '$cantidad productos',
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: cs.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
