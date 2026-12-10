import '../data/models/enums.dart';
import '../data/models/movimiento.dart';
import '../data/repositories/movimientos_repository.dart';
import 'carga_notifier.dart';

class MovimientosProvider extends CargaNotifier<Movimiento> {
  MovimientosProvider(this._repo);

  final MovimientosRepository _repo;
  TipoMovimiento _filtroTipo = TipoMovimiento.entrada;

  TipoMovimiento get filtroTipo => _filtroTipo;

  List<Movimiento> get filtrados =>
      items.where((m) => m.tipo == _filtroTipo).toList();

  List<Movimiento> delProducto(int productoId) =>
      items.where((m) => m.producto.id == productoId).toList();

  void filtrarPorTipo(TipoMovimiento tipo) {
    _filtroTipo = tipo;
    notifyListeners();
  }

  @override
  Future<List<Movimiento>> obtener() => _repo.listar();
}
