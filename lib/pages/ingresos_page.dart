import 'package:material_ui/material_ui.dart';

import '../models/movimiento.dart';
import '../widgets/confirmacion_eliminacion.dart';

class IngresosPage extends StatefulWidget {
  const IngresosPage({
    required this.ingresos,
    required this.onDelete,
    required this.onEdit,
    super.key,
  });

  final List<Ingreso> ingresos;
  final ValueChanged<Ingreso> onDelete;
  final ValueChanged<int> onEdit;

  @override
  State<IngresosPage> createState() => _IngresosPageState();
}

class _IngresosPageState extends State<IngresosPage> {
  final TextEditingController _busquedaController = TextEditingController();
  String _textoBusqueda = '';
  String _filtroEstado = 'Todos';
  String _filtroCategoria = 'Todas';
  String _orden = 'recientes';

  static const _categorias = [
    'Salario',
    'Pensión',
    'Alquileres',
    'Inversiones',
    'Regalos',
    'Otros',
  ];

  @override
  void dispose() {
    _busquedaController.dispose();
    super.dispose();
  }

  List<Ingreso> _obtenerIngresosFiltrados() {
    final consulta = _textoBusqueda.trim().toLowerCase();

    final filtrados = widget.ingresos.where((ingreso) {
      final coincideTexto =
          consulta.isEmpty ||
          ingreso.descripcion.toLowerCase().contains(consulta);
      final coincideEstado =
          _filtroEstado == 'Todos' ||
          (_filtroEstado == 'Cobrados' && ingreso.cobrado) ||
          (_filtroEstado == 'Pendientes' && !ingreso.cobrado);
      final coincideCategoria =
          _filtroCategoria == 'Todas' || ingreso.categoria == _filtroCategoria;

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

  Future<void> _eliminarIngreso(BuildContext context, Ingreso ingreso) async {
    if (await confirmarEliminacion(context, ingreso.descripcion)) {
      final int realIndex = widget.ingresos.indexOf(ingreso);
      if (realIndex >= 0) {
        widget.onDelete(ingreso);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final ingresosFiltrados = _obtenerIngresosFiltrados();
    final totalFiltrado = ingresosFiltrados.fold(
      0.0,
      (suma, ingreso) => suma + ingreso.importe,
    );

    if (widget.ingresos.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: const Text('Ingresos')),
        body: const Center(child: Text('Todavía no hay ingresos.')),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Ingresos'),
        actions: [
          PopupMenuButton<String>(
            tooltip: 'Ordenar ingresos',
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
                  children: ['Todos', 'Cobrados', 'Pendientes'].map((estado) {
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
                      'Mostrando ${ingresosFiltrados.length} ingreso(s)',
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
            child: ingresosFiltrados.isEmpty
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
                    itemCount: ingresosFiltrados.length,
                    itemBuilder: (context, index) {
                      final ingreso = ingresosFiltrados[index];
                      final realIndex = widget.ingresos.indexOf(ingreso);
                      final isDark =
                          Theme.of(context).brightness == Brightness.dark;
                      final color = ingreso.cobrado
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
                            backgroundColor: Color(0xFFE5EEDC),
                            child: Icon(
                              Icons.savings,
                              color: Color(0xFF355B43),
                            ),
                          ),
                          title: Text(
                            ingreso.descripcion,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${ingreso.categoria} · '
                                '${ingreso.fecha.day}/${ingreso.fecha.month}/${ingreso.fecha.year} · '
                                '${ingreso.importe.toStringAsFixed(2)} €',
                              ),
                              const SizedBox(height: 4),
                              Row(
                                children: [
                                  Icon(
                                    ingreso.cobrado
                                        ? Icons.check_circle
                                        : Icons.schedule,
                                    size: 16,
                                    color: color,
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    ingreso.cobrado ? 'Cobrado' : 'Pendiente',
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
                            tooltip: 'Eliminar ingreso',
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () => _eliminarIngreso(context, ingreso),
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
