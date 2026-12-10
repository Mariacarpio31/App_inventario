import '../data/models/enums.dart';
import '../data/models/producto.dart';
import '../data/repositories/productos_repository.dart';
import 'carga_notifier.dart';

class ProductosProvider extends CargaNotifier<Producto> {
  ProductosProvider(this._repo);

  final ProductosRepository _repo;
  String _query = '';
  EstadoStock? _filtroEstado; // null = Todos
  int? _filtroCategoriaId; // null = Todas

  EstadoStock? get filtroEstado => _filtroEstado;
  int? get filtroCategoriaId => _filtroCategoriaId;
  String get query => _query;

  /// Productos que cumplen la búsqueda y los filtros actuales.
  List<Producto> get filtrados {
    final q = _query.trim().toLowerCase();
    return items.where((p) {
      final coincideEstado =
          _filtroEstado == null || p.estadoStock == _filtroEstado;
      final coincideCategoria =
          _filtroCategoriaId == null || p.categoria.id == _filtroCategoriaId;
      final coincideTexto =
          q.isEmpty ||
          p.nombre.toLowerCase().contains(q) ||
          p.codigo.toLowerCase().contains(q);
      return coincideEstado && coincideCategoria && coincideTexto;
    }).toList();
  }

  void buscar(String texto) {
    _query = texto;
    notifyListeners();
  }

  void filtrarPorEstado(EstadoStock? estado) {
    _filtroEstado = estado;
    notifyListeners();
  }

  void filtrarPorCategoria(int? categoriaId) {
    _filtroCategoriaId = categoriaId;
    notifyListeners();
  }

  Producto? porId(int? id) {
    for (final p in items) {
      if (p.id == id) return p;
    }
    return null;
  }

  @override
  Future<List<Producto>> obtener() => _repo.listar();
}
