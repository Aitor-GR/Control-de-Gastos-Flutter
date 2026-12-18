import 'package:material_ui/material_ui.dart';

import '../models/movimiento.dart';

class NuevoMovimientoPage extends StatefulWidget {
  const NuevoMovimientoPage({
    required this.esIngreso,
    this.movimiento,
    super.key,
  }) : assert(
         movimiento == null ||
             (esIngreso ? movimiento is Ingreso : movimiento is Gasto),
       );

  final bool esIngreso;
  final Movimiento? movimiento;

  @override
  State<NuevoMovimientoPage> createState() => _NuevoMovimientoPageState();
}

class _NuevoMovimientoPageState extends State<NuevoMovimientoPage> {
  final _formKey = GlobalKey<FormState>();
  final _descripcionController = TextEditingController();
  final _importeController = TextEditingController();

  final _categoriasGasto = const [
    'Vivienda',
    'Alimentación',
    'Transporte',
    'Ocio',
    'Tecnología',
    'Servicios',
    'Educación',
    'Otros',
  ];
  final _categoriasIngreso = const [
    'Salario',
    'Pensión',
    'Alquileres',
    'Inversiones',
    'Regalos',
    'Otros',
  ];

  String? _categoria;
  DateTime _fecha = DateTime.now();
  bool _completado = false;

  @override
  void initState() {
    super.initState();
    final movimiento = widget.movimiento;
    if (movimiento != null) {
      _descripcionController.text = movimiento.descripcion;
      _importeController.text = movimiento.importe.toString();
      _categoria = movimiento.categoria;
      _fecha = movimiento.fecha;
      _completado = movimiento.completado;
    }
  }

  List<String> get _categorias =>
      widget.esIngreso ? _categoriasIngreso : _categoriasGasto;

  Future<void> _seleccionarFecha() async {
    final fechaSeleccionada = await showDatePicker(
      context: context,
      initialDate: _fecha,
      firstDate: DateTime(2020),
      lastDate: DateTime(2035),
    );

    if (fechaSeleccionada != null) {
      setState(() {
        _fecha = fechaSeleccionada;
      });
    }
  }

  void _guardar() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final descripcion = _descripcionController.text.trim();
    final importe = double.parse(_importeController.text.trim());
    final movimiento = widget.esIngreso
        ? Ingreso(
            descripcion: descripcion,
            importe: importe,
            categoria: _categoria!,
            fecha: _fecha,
            cobrado: _completado,
          )
        : Gasto(
            descripcion: descripcion,
            importe: importe,
            categoria: _categoria!,
            fecha: _fecha,
            pagado: _completado,
          );

    Navigator.pop(context, movimiento);
  }

  @override
  void dispose() {
    _descripcionController.dispose();
    _importeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final accent = isDark ? const Color(0xFFD4A72C) : const Color(0xFF355B43);
    final cardColor = isDark
        ? const Color(0xFF1C241D)
        : const Color(0xFFFFFCEF);
    final borderColor = isDark
        ? const Color(0xFF8C782C)
        : const Color(0xFFC9A96E);
    final tipo = widget.esIngreso ? 'ingreso' : 'gasto';
    final tipoCapitalizado = widget.esIngreso ? 'Ingreso' : 'Gasto';
    final estado = widget.esIngreso ? 'Cobrado' : 'Pagado';
    final accion = widget.movimiento == null ? 'Nuevo' : 'Editar';

    return Scaffold(
      appBar: AppBar(title: Text('$accion $tipo')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _descripcionController,
              decoration: const InputDecoration(labelText: 'Descripción'),
              validator: (valor) {
                if (valor == null || valor.trim().isEmpty) {
                  return 'Introduzca una descripción';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _importeController,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(labelText: 'Importe'),
              validator: (valor) {
                if (valor == null || valor.trim().isEmpty) {
                  return 'Introduzca el importe';
                }

                final importe = double.tryParse(valor.trim());
                if (importe == null) {
                  return 'Debe introducir un número válido';
                }
                if (importe <= 0) {
                  return 'El importe debe ser mayor que cero';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              initialValue: _categoria,
              decoration: const InputDecoration(labelText: 'Categoría'),
              items: _categorias.map((categoria) {
                return DropdownMenuItem(
                  value: categoria,
                  child: Text(categoria),
                );
              }).toList(),
              onChanged: (valor) {
                setState(() {
                  _categoria = valor;
                });
              },
              validator: (valor) {
                if (valor == null) {
                  return 'Seleccione una categoría';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            ListTile(
              tileColor: cardColor,
              shape: RoundedRectangleBorder(
                side: BorderSide(color: borderColor, width: 1.5),
                borderRadius: BorderRadius.circular(18),
              ),
              leading: Icon(Icons.calendar_today, color: accent),
              title: Text(
                'Fecha',
                style: TextStyle(color: accent, fontWeight: FontWeight.bold),
              ),
              subtitle: Text(
                '${_fecha.day}/${_fecha.month}/${_fecha.year}',
                style: TextStyle(
                  color: isDark
                      ? const Color(0xFFE4D7B9)
                      : const Color(0xFF7A6248),
                ),
              ),
              trailing: IconButton(
                icon: const Icon(Icons.edit_calendar),
                color: isDark
                    ? const Color(0xFFD4A72C)
                    : const Color(0xFF78A64B),
                onPressed: _seleccionarFecha,
              ),
            ),
            CheckboxListTile(
              title: Text(
                estado,
                style: TextStyle(color: accent, fontWeight: FontWeight.bold),
              ),
              activeColor: isDark
                  ? const Color(0xFFD4A72C)
                  : const Color(0xFF78A64B),
              checkColor: isDark ? const Color(0xFF17110A) : Colors.white,
              value: _completado,
              onChanged: (valor) {
                setState(() {
                  _completado = valor ?? false;
                });
              },
            ),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: isDark
                      ? const Color(0xFFD4A72C)
                      : const Color(0xFFD9B44A),
                  foregroundColor: isDark
                      ? const Color(0xFF17110A)
                      : const Color(0xFF1F402E),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  textStyle: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24),
                    side: BorderSide(color: borderColor, width: 2),
                  ),
                ),
                onPressed: _guardar,
                icon: const Icon(Icons.payments),
                label: Text('Guardar $tipoCapitalizado'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
