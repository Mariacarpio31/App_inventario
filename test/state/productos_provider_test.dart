import 'package:flutter_test/flutter_test.dart';
import 'package:inventarios_app/core/errors/app_exception.dart';
import 'package:inventarios_app/data/mock/mock_data.dart';
import 'package:inventarios_app/data/models/enums.dart';
import 'package:inventarios_app/data/models/producto.dart';
import 'package:inventarios_app/data/repositories/productos_repository.dart';
import 'package:inventarios_app/state/carga_notifier.dart';
import 'package:inventarios_app/state/productos_provider.dart';

/// Repositorio falso para probar el provider sin red ni esperas.
class _RepoFalso implements ProductosRepository {
  bool falla = false;

  @override
  Future<List<Producto>> listar() async {
    if (falla) throw const AppException('Sin conexión');
    return productosMock;
  }
}

void main() {
  late _RepoFalso repo;
  late ProductosProvider provider;

  setUp(() {
    repo = _RepoFalso();
    provider = ProductosProvider(repo);
  });

  test('empieza cargando y pasa a datos', () async {
    final estados = <EstadoCarga>[];
    provider.addListener(() => estados.add(provider.estadoCarga));

    expect(provider.estadoCarga, EstadoCarga.cargando);
    await provider.cargar();

    expect(estados, [EstadoCarga.cargando, EstadoCarga.datos]);
    expect(provider.items, hasLength(8));
    expect(provider.error, isNull);
  });

  test(
    'si el repositorio falla queda en error y se recupera al reintentar',
    () async {
      repo.falla = true;
      await provider.cargar();
      expect(provider.estadoCarga, EstadoCarga.error);
      expect(provider.error, 'Sin conexión');

      repo.falla = false;
      await provider.cargar();
      expect(provider.estadoCarga, EstadoCarga.datos);
      expect(provider.error, isNull);
    },
  );

  test('buscar y filtrar por estado combinan sus criterios', () async {
    await provider.cargar();

    provider.buscar('cable');
    expect(provider.filtrados, hasLength(1));
    expect(provider.filtrados.single.codigo, 'ELE-0031');

    provider.buscar('');
    provider.filtrarPorEstado(EstadoStock.agotado);
    expect(provider.filtrados, hasLength(1));
    expect(provider.filtrados.single.nombre, 'Casco de seguridad');

    provider.buscar('taladro');
    expect(provider.filtrados, isEmpty);

    provider.filtrarPorEstado(EstadoStock.disponible);
    expect(provider.filtrados.single.codigo, 'HER-0012');

    // El filtro por categoría también se combina con los demás.
    provider.buscar('');
    provider.filtrarPorEstado(null);
    provider.filtrarPorCategoria(2);
    expect(provider.filtrados, hasLength(3));
    expect(provider.filtrados.every((p) => p.categoria.id == 2), isTrue);
  });

  test('porId devuelve el producto o null', () async {
    await provider.cargar();
    expect(provider.porId(2)?.nombre, 'Cable eléctrico 12 AWG (rollo)');
    expect(provider.porId(999), isNull);
  });

  test('no notifica si se destruye mientras carga', () async {
    final carga = provider.cargar();
    provider.dispose();
    await expectLater(carga, completes);
  });
}
