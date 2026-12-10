import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';

import '../data/mock/demo_settings.dart';
import '../data/repositories/categorias_repository.dart';
import '../data/repositories/movimientos_repository.dart';
import '../data/repositories/productos_repository.dart';
import 'categorias_provider.dart';
import 'movimientos_provider.dart';
import 'productos_provider.dart';

/// Todos los providers de la app, en un solo lugar. El orden importa:
/// cada uno puede leer (`context.read`) los que están antes.
/// Se crean la primera vez que alguien los usa (carga perezosa), así que
/// la carga de cada lista empieza al abrir su pantalla.
class AppProviders extends StatelessWidget {
  const AppProviders({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => DemoSettings()),
        // Repositorios: se piden por su contrato, no por su clase concreta.
        Provider<ProductosRepository>(
          create: (c) => MockProductosRepository(c.read<DemoSettings>()),
        ),
        Provider<CategoriasRepository>(
          create: (c) => MockCategoriasRepository(c.read<DemoSettings>()),
        ),
        Provider<MovimientosRepository>(
          create: (c) => MockMovimientosRepository(c.read<DemoSettings>()),
        ),
        ChangeNotifierProvider(
          create: (c) =>
              ProductosProvider(c.read<ProductosRepository>())..cargar(),
        ),
        ChangeNotifierProvider(
          create: (c) =>
              CategoriasProvider(c.read<CategoriasRepository>())..cargar(),
        ),
        ChangeNotifierProvider(
          create: (c) =>
              MovimientosProvider(c.read<MovimientosRepository>())..cargar(),
        ),
      ],
      child: child,
    );
  }
}
