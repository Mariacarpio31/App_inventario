import 'categoria.dart';
import 'enums.dart';

class Producto {
  const Producto({
    required this.id,
    required this.codigo,
    required this.nombre,
    required this.stock,
    required this.stockMinimo,
    required this.precio,
    required this.unidad,
    required this.categoria,
    this.descripcion,
  });

  final int id;
  final String codigo;
  final String nombre;
  final int stock;
  final int stockMinimo;
  final double precio;
  final String unidad;
  final Categoria categoria;
  final String? descripcion;

  /// 0 = agotado, menos de 5 = stock bajo, el resto = disponible.
  EstadoStock get estadoStock {
    if (stock <= 0) return EstadoStock.agotado;
    if (stock < 5) return EstadoStock.bajo;
    return EstadoStock.disponible;
  }
}
