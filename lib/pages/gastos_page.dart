import 'package:material_ui/material_ui.dart';

import '../models/movimiento.dart';
import '../widgets/confirmacion_eliminacion.dart';

class GastosPage extends StatefulWidget {
  const GastosPage({
    required this.gastos,
    required this.onDelete,
    required this.onEdit,
    super.key,
  });

  final List<Gasto> gastos;
  final ValueChanged<Gasto> onDelete;
  final ValueChanged<int> onEdit;

  @override
  State<GastosPage> createState() => _GastosPageState();
}

class _GastosPageState extends State<GastosPage> {
  final TextEditingController _busquedaController = TextEditingController();
  String _textoBusqueda = '';
  String _filtroEstado = 'Todos';
  String _filtroCategoria = 'Todas';
  String _orden = 'recientes';

  static const _categorias = [
    'Vivienda',
    'Alimentación',
    'Transporte',
    'Ocio',
    'Tecnología',
    'Servicios',
    'Educación',
    'Otros',
  ];

  @override
  void dispose() {
    _busquedaController.dispose();
    super.dispose();
  }

  List<Gasto> _obtenerGastosFiltrados() {
    final consulta = _textoBusqueda.trim().toLowerCase();

    final filtrados = widget.gastos.where((gasto) {
      final coincideTexto =
          consulta.isEmpty ||
          gasto.descripcion.toLowerCase().contains(consulta);
      final coincideEstado =
          _filtroEstado == 'Todos' ||
          (_filtroEstado == 'Pagados' && gasto.pagado) ||
          (_filtroEstado == 'Pendientes' && !gasto.pagado);
      final coincideCategoria =
          _filtroCategoria == 'Todas' || gasto.categoria == _filtroCategoria;

      return coincideTexto && coincideEstado && coincideCategoria;
    }).toList();

    if (_orden == 'mayor_importe') {
      filtrados.sort((a, b) => b.importe.compareTo(a.importe));
    } else if (_orden == 'menor_importe') {
      filtrados.sort((a, b) => a.importe.compareTo(b.importe));
    } else {
      filtrados.sort((a, b) => b.fecha.compareTo(a.fecha));
    }

    return filtrados;
  }

  void _limpiarFiltros() {
    _busquedaController.clear();
    setState(() {
      _textoBusqueda = '';
      _filtroEstado = 'Todos';
      _filtroCategoria = 'Todas';
      _orden = 'recientes';
    });
  }

  Future<void> _eliminarGasto(BuildContext context, Gasto gasto) async {
    if (await confirmarEliminacion(context, gasto.descripcion)) {
      final int realIndex = widget.gastos.indexOf(gasto);
      if (realIndex >= 0) {
        widget.onDelete(gasto);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final gastosFiltrados = _obtenerGastosFiltrados();
    final totalFiltrado = gastosFiltrados.fold(
      0.0,
      (suma, gasto) => suma + gasto.importe,
    );

    if (widget.gastos.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: const Text('Gastos')),
        body: const Center(child: Text('Todavía no hay gastos.')),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Gastos'),
        actions: [
          PopupMenuButton<String>(
            tooltip: 'Ordenar gastos',
            icon: const Icon(Icons.sort),
            initialValue: _orden,
            onSelected: (valor) => setState(() => _orden = valor),
            itemBuilder: (context) => const [
              PopupMenuItem(value: 'recientes', child: Text('Más recientes')),
              PopupMenuItem(
                value: 'mayor_importe',
                child: Text('Mayor importe'),
              ),
              PopupMenuItem(
                value: 'menor_importe',
                child: Text('Menor importe'),
              ),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: Column(
              children: [
                TextField(
                  controller: _busquedaController,
                  decoration: InputDecoration(
                    hintText: 'Buscar por descripción...',
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: _textoBusqueda.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear),
                            onPressed: _limpiarBusqueda,
                          )
                        : null,
                    border: const OutlineInputBorder(),
                    isDense: true,
                  ),
                  onChanged: (valor) => setState(() => _textoBusqueda = valor),
                ),
                const SizedBox(height: 8),
                Row(
                  children: ['Todos', 'Pagados', 'Pendientes'].map((estado) {
                    return Padding(
                      padding: const EdgeInsets.only(right: 6),
                      child: ChoiceChip(
                        label: Text(estado),
                        selected: _filtroEstado == estado,
                        onSelected: (_) =>
                            setState(() => _filtroEstado = estado),
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 8),
                DropdownButtonFormField<String>(
                  initialValue: _filtroCategoria,
                  decoration: const InputDecoration(
                    labelText: 'Categoría',
                    isDense: true,
                  ),
                  items: ['Todas', ..._categorias].map((categoria) {
                    return DropdownMenuItem(
                      value: categoria,
                      child: Text(categoria),
                    );
                  }).toList(),
                  onChanged: (valor) {
                    if (valor != null) {
                      setState(() => _filtroCategoria = valor);
                    }
                  },
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Mostrando ${gastosFiltrados.length} gasto(s)',
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    Text(
                      'Total: ${totalFiltrado.toStringAsFixed(2)} €',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Expanded(
            child: gastosFiltrados.isEmpty
                ? Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text('No hay coincidencias con los filtros.'),
                        const SizedBox(height: 8),
                        ElevatedButton(
                          onPressed: _limpiarFiltros,
                          child: const Text('Limpiar filtros'),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                    itemCount: gastosFiltrados.length,
                    itemBuilder: (context, index) {
                      final gasto = gastosFiltrados[index];
                      final realIndex = widget.gastos.indexOf(gasto);
                      final isDark =
                          Theme.of(context).brightness == Brightness.dark;
                      final color = gasto.pagado
                          ? (isDark ? const Color(0xFF73D6A3) : Colors.green)
                          : (isDark ? const Color(0xFFFFB45F) : Colors.orange);
                      return Card(
                        color: isDark
                            ? const Color(0xFF251820)
                            : const Color(0xFFFFFCEF),
                        margin: const EdgeInsets.only(bottom: 12),
                        child: ListTile(
                          onTap: () => widget.onEdit(realIndex),
                          leading: const CircleAvatar(
                            backgroundColor: Color(0xFFF4E8D8),
                            child: Icon(
                              Icons.receipt_long,
                              color: Color(0xFF7A6248),
                            ),
                          ),
                          title: Text(
                            gasto.descripcion,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${gasto.categoria} · '
                                '${gasto.fecha.day}/${gasto.fecha.month}/${gasto.fecha.year} · '
                                '${gasto.importe.toStringAsFixed(2)} €',
                              ),
                              const SizedBox(height: 4),
                              Row(
                                children: [
                                  Icon(
                                    gasto.pagado
                                        ? Icons.check_circle
                                        : Icons.schedule,
                                    size: 16,
                                    color: color,
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    gasto.pagado ? 'Pagado' : 'Pendiente',
                                    style: TextStyle(
                                      color: color,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          trailing: IconButton(
                            tooltip: 'Eliminar gasto',
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () => _eliminarGasto(context, gasto),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  void _limpiarBusqueda() {
    _busquedaController.clear();
    setState(() => _textoBusqueda = '');
  }
}
