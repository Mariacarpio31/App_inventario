import '../mock/demo_settings.dart';
import '../mock/mock_data.dart';
import '../models/producto.dart';
import 'simulated_network.dart';

/// Contrato: de dónde vienen los productos no le importa a quien los pide.
abstract class ProductosRepository {
  Future<List<Producto>> listar();
}

class MockProductosRepository implements ProductosRepository {
  MockProductosRepository(this._demo);

  final DemoSettings _demo;

  @override
  Future<List<Producto>> listar() => simularRed(_demo, () => productosMock);
}
