import 'enums.dart';
import 'producto.dart';

class Movimiento {
  const Movimiento({
    required this.id,
    required this.producto,
    required this.tipo,
    required this.cantidad,
    required this.fecha,
    this.observaciones,
  });

  final int id;
  final Producto producto;
  final TipoMovimiento tipo;
  final int cantidad;
  final DateTime fecha;
  final String? observaciones;

  /// Texto con signo usado en las tarjetas: +10 (entrada) o -3 (salida).
  String get cantidadConSigno =>
      '${tipo == TipoMovimiento.entrada ? '+' : '-'}$cantidad';
}
