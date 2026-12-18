import 'package:material_ui/material_ui.dart';

import '../models/movimiento.dart';
import '../widgets/resumen_graficas.dart';

class ResumenPage extends StatelessWidget {
  const ResumenPage({required this.ingresos, required this.gastos, super.key});

  final List<Ingreso> ingresos;
  final List<Gasto> gastos;

  @override
  Widget build(BuildContext context) {
    final totalIngresos = ingresos.fold<double>(
      0,
      (suma, ingreso) => suma + ingreso.importe,
    );
    final totalGastos = gastos.fold<double>(
      0,
      (suma, gasto) => suma + gasto.importe,
    );
    final balance = totalIngresos - totalGastos;
    final movimientos = <Movimiento>[...ingresos, ...gastos]
      ..sort((a, b) => b.fecha.compareTo(a.fecha));

    return TabBarView(
      children: [
        Column(
          children: [
            Card(
              color: Theme.of(context).brightness == Brightness.dark
                  ? const Color(0xFF8F263A)
                  : const Color(0xFF355B43),
              margin: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Balance total',
                      style: TextStyle(color: Colors.white70, fontSize: 16),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '${balance.toStringAsFixed(2)} €',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            'Ingresos: ${totalIngresos.toStringAsFixed(2)} €',
                            style: const TextStyle(color: Colors.white),
                          ),
                        ),
                        Expanded(
                          child: Text(
                            'Gastos: ${totalGastos.toStringAsFixed(2)} €',
                            textAlign: TextAlign.end,
                            style: const TextStyle(color: Colors.white),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: movimientos.isEmpty
                  ? const Center(child: Text('Todavía no hay movimientos.'))
                  : ListView.builder(
                      padding: const EdgeInsets.all(16),
                      itemCount: movimientos.length,
                      itemBuilder: (context, index) {
                        final movimiento = movimientos[index];
                        final esIngreso = movimiento is Ingreso;
                        final completado = movimiento.completado;
                        final isDark =
                            Theme.of(context).brightness == Brightness.dark;
                        final estadoColor = completado
                            ? (isDark ? const Color(0xFF73D6A3) : Colors.green)
                            : (isDark
                                  ? const Color(0xFFFFB45F)
                                  : Colors.orange);
                        return Card(
                          color: isDark
                              ? const Color(0xFF251820)
                              : const Color(0xFFFFFCEF),
                          margin: const EdgeInsets.only(bottom: 12),
                          child: ListTile(
                            leading: Icon(
                              esIngreso ? Icons.south_west : Icons.north_east,
                              color: esIngreso
                                  ? (isDark
                                        ? const Color(0xFFFFA45E)
                                        : const Color(0xFF355B43))
                                  : (isDark
                                        ? const Color(0xFFFF7777)
                                        : const Color(0xFFB65C43)),
                            ),
                            title: Text(
                              movimiento.descripcion,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            subtitle: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '${movimiento.categoria} · '
                                  '${movimiento.fecha.day}/${movimiento.fecha.month}/${movimiento.fecha.year}',
                                ),
                                const SizedBox(height: 4),
                                Row(
                                  children: [
                                    Icon(
                                      completado
                                          ? Icons.check_circle
                                          : Icons.schedule,
                                      size: 16,
                                      color: estadoColor,
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      esIngreso
                                          ? (completado
                                                ? 'Cobrado'
                                                : 'Pendiente')
                                          : (completado
                                                ? 'Pagado'
                                                : 'Pendiente'),
                                      style: TextStyle(
                                        color: estadoColor,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            trailing: Text(
                              '${esIngreso ? '+' : '-'}'
                              '${movimiento.importe.toStringAsFixed(2)} €',
                              style: TextStyle(
                                color: esIngreso
                                    ? (isDark
                                          ? const Color(0xFFFFA45E)
                                          : const Color(0xFF355B43))
                                    : (isDark
                                          ? const Color(0xFFFF7777)
                                          : const Color(0xFFB65C43)),
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
        ResumenGraficas(ingresos: ingresos, gastos: gastos),
      ],
    );
  }
}
