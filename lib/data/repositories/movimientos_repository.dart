import '../mock/demo_settings.dart';
import '../mock/mock_data.dart';
import '../models/movimiento.dart';
import 'simulated_network.dart';

/// Contrato: de dónde vienen los movimientos no le importa a quien los pide.
abstract class MovimientosRepository {
  Future<List<Movimiento>> listar();
}

class MockMovimientosRepository implements MovimientosRepository {
  MockMovimientosRepository(this._demo);

  final DemoSettings _demo;

  @override
  Future<List<Movimiento>> listar() => simularRed(_demo, () => movimientosMock);
}
