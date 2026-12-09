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
        padding: const EdgeInsets.symmetric(horizontal: Spacing.lg),
        itemCount: categoriasMock.length,
        separatorBuilder: (_, _) => const SizedBox(height: Spacing.sm),
        itemBuilder: (context, i) {
          final categoria = categoriasMock[i];
          final cantidad = productosDeCategoria(categoria.id);
          return Card.filled(
            margin: EdgeInsets.zero,
            color: cs.surfaceContainerLow,
            child: ListTile(
              leading: const Icon(Icons.category_outlined),
              title: Text(categoria.nombre),
              subtitle: Text(categoria.descripcion ?? ''),
              trailing: Text(
                cantidad == 1 ? '1 producto' : '$cantidad productos',
                style: theme.textTheme.labelLarge?.copyWith(
                  color: cs.onSurfaceVariant,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
