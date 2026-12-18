abstract class Movimiento {
  const Movimiento({
    required this.descripcion,
    required this.importe,
    required this.categoria,
    required this.fecha,
  });

  final String descripcion;
  final double importe;
  final String categoria;
  final DateTime fecha;
  bool get completado;
}

class Gasto extends Movimiento {
  const Gasto({
    required super.descripcion,
    required super.importe,
    required super.categoria,
    required super.fecha,
    required this.pagado,
  });

  final bool pagado;

  @override
  bool get completado => pagado;
}

class Ingreso extends Movimiento {
  const Ingreso({
    required super.descripcion,
    required super.importe,
    required super.categoria,
    required super.fecha,
    required this.cobrado,
  });

  final bool cobrado;

  @override
  bool get completado => cobrado;
}
