import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../core/theme/spacing.dart';
import '../../data/mock/demo_settings.dart';
import '../atoms/app_button.dart';
import '../atoms/status_badge.dart';
import '../organisms/confirm_dialog.dart';
import '../templates/lista_template.dart';

class PerfilPage extends StatelessWidget {
  const PerfilPage({super.key});

  Future<void> _cerrarSesion(BuildContext context) async {
    final ok = await showConfirmDialog(
      context,
      title: '¿Cerrar sesión?',
      message: 'Tendrás que iniciar sesión de nuevo para continuar.',
      confirmLabel: 'Cerrar sesión',
      destructive: true,
    );
    if (ok && context.mounted) context.go('/login');
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final demo = context.watch<DemoSettings>();
    return ListaTemplate(
      title: 'Perfil',
      body: ListView(
        padding: const EdgeInsets.all(Spacing.lg),
        children: [
          Column(
            spacing: Spacing.sm,
            children: [
              CircleAvatar(
                radius: 36,
                backgroundColor: cs.primaryContainer,
                child: Icon(
                  Icons.person,
                  size: 40,
                  color: cs.onPrimaryContainer,
                ),
              ),
              Text('Administrador', style: theme.textTheme.titleLarge),
              Text(
                'admin@inventarios.com',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: cs.onSurfaceVariant,
                ),
              ),
              const StatusBadge(label: 'ADMIN', tono: BadgeTono.terciario),
            ],
          ),
          const SizedBox(height: Spacing.md),
          AppButton(
            label: 'Cerrar sesión',
            icon: Icons.logout,
            style: AppButtonStyle.tonal,
            onPressed: () => _cerrarSesion(context),
          ),
          const SizedBox(height: Spacing.md),
          Text(
            'Puedes crear, editar y eliminar categorías y productos, y '
            'registrar movimientos.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: cs.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: Spacing.xl),
          Card.filled(
            margin: EdgeInsets.zero,
            color: cs.surfaceContainerLow,
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.palette_outlined),
                  title: const Text('Galería de diseño'),
                  subtitle: const Text('Todos los componentes de la app'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => context.push('/galeria'),
                ),
                SwitchListTile(
                  secondary: const Icon(Icons.wifi_off),
                  title: const Text('Simular error de red'),
                  subtitle: const Text(
                    'Solo para la demo: prueba los estados de error y '
                    'reintento.',
                  ),
                  value: demo.simularError,
                  onChanged: (v) => demo.simularError = v,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
