import 'package:fl_chart/fl_chart.dart';
import 'package:material_ui/material_ui.dart';

import '../models/movimiento.dart';

class ResumenGraficas extends StatelessWidget {
  const ResumenGraficas({
    required this.ingresos,
    required this.gastos,
    super.key,
  });

  final List<Ingreso> ingresos;
  final List<Gasto> gastos;

  Map<String, double> _agruparGastosPorCategoria() {
    final totales = <String, double>{};
    for (final gasto in gastos) {
      totales[gasto.categoria] =
          (totales[gasto.categoria] ?? 0) + gasto.importe;
    }
    return totales;
  }

  Map<String, double> _agruparIngresosPorCategoria() {
    final totales = <String, double>{};
    for (final ingreso in ingresos) {
      totales[ingreso.categoria] =
          (totales[ingreso.categoria] ?? 0) + ingreso.importe;
    }
    return totales;
  }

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
    final maximo = totalIngresos > totalGastos ? totalIngresos : totalGastos;
    final techoY = maximo == 0 ? 1.0 : maximo * 1.25;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          color: Theme.of(context).brightness == Brightness.dark
              ? const Color(0xFF251820)
              : const Color(0xFFFFFCEF),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Ingresos vs Gastos',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  height: 220,
                  child: BarChart(
                    BarChartData(
                      maxY: techoY,
                      borderData: FlBorderData(show: false),
                      gridData: const FlGridData(
                        show: true,
                        drawVerticalLine: false,
                      ),
                      titlesData: FlTitlesData(
                        topTitles: const AxisTitles(
                          sideTitles: SideTitles(showTitles: false),
                        ),
                        rightTitles: const AxisTitles(
                          sideTitles: SideTitles(showTitles: false),
                        ),
                        leftTitles: const AxisTitles(
                          sideTitles: SideTitles(
                            showTitles: true,
                            reservedSize: 48,
                          ),
                        ),
                        bottomTitles: AxisTitles(
                          sideTitles: SideTitles(
                            showTitles: true,
                            getTitlesWidget: (value, meta) {
                              final texto = switch (value.toInt()) {
                                0 => 'Ingresos',
                                1 => 'Gastos',
                                _ => '',
                              };
                              return Padding(
                                padding: const EdgeInsets.only(top: 8),
                                child: Text(
                                  texto,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                      barGroups: [
                        BarChartGroupData(
                          x: 0,
                          barRods: [
                            BarChartRodData(
                              toY: totalIngresos,
                              color:
                                  Theme.of(context).brightness ==
                                      Brightness.dark
                                  ? const Color(0xFFFF8A3D)
                                  : Colors.green,
                              width: 42,
                            ),
                          ],
                        ),
                        BarChartGroupData(
                          x: 1,
                          barRods: [
                            BarChartRodData(
                              toY: totalGastos,
                              color:
                                  Theme.of(context).brightness ==
                                      Brightness.dark
                                  ? const Color(0xFFC3394D)
                                  : Colors.red,
                              width: 42,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        _GraficaSectoresCategorias(
          titulo: 'Gastos por categoría',
          totales: _agruparGastosPorCategoria(),
        ),
        _GraficaSectoresCategorias(
          titulo: 'Ingresos por categoría',
          totales: _agruparIngresosPorCategoria(),
        ),
      ],
    );
  }
}

class _GraficaSectoresCategorias extends StatelessWidget {
  const _GraficaSectoresCategorias({
    required this.titulo,
    required this.totales,
  });

  final String titulo;
  final Map<String, double> totales;

  static const _coloresClaros = [
    Color(0xFF355B43),
    Color(0xFFC9A96E),
    Color(0xFFB65C43),
    Color(0xFF527DAA),
    Color(0xFF8A6A9E),
    Color(0xFF78A64B),
  ];

  @override
  Widget build(BuildContext context) {
    final entradas = totales.entries.toList();
    final total = totales.values.fold<double>(0, (suma, valor) => suma + valor);

    final isDark = Theme.of(context).brightness == Brightness.dark;
    final colores = isDark
        ? const [
            Color(0xFFFF8A3D),
            Color(0xFFC3394D),
            Color(0xFF9B628E),
            Color(0xFFFFB45F),
            Color(0xFFE9859A),
            Color(0xFFFFD1B3),
          ]
        : _coloresClaros;
    return Card(
      color: isDark ? const Color(0xFF251820) : const Color(0xFFFFFCEF),
      margin: const EdgeInsets.only(top: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              titulo,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            if (entradas.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 20),
                child: Text('Sin datos para mostrar.'),
              )
            else ...[
              SizedBox(
                height: 210,
                child: PieChart(
                  PieChartData(
                    sectionsSpace: 2,
                    centerSpaceRadius: 36,
                    sections: List.generate(entradas.length, (index) {
                      final entrada = entradas[index];
                      final porcentaje = entrada.value / total * 100;
                      final color = colores[index % colores.length];

                      return PieChartSectionData(
                        value: entrada.value,
                        color: color,
                        radius: 65,
                        title: '${porcentaje.toStringAsFixed(0)}%',
                        titleStyle: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                        ),
                      );
                    }),
                  ),
                ),
              ),
              Wrap(
                spacing: 12,
                runSpacing: 8,
                children: List.generate(entradas.length, (index) {
                  final entrada = entradas[index];
                  final color = colores[index % colores.length];
                  final porcentaje = entrada.value / total * 100;

                  return Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(width: 12, height: 12, color: color),
                      const SizedBox(width: 6),
                      Text(
                        '${entrada.key}: ${entrada.value.toStringAsFixed(2)} € '
                        '(${porcentaje.toStringAsFixed(0)}%)',
                      ),
                    ],
                  );
                }),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
