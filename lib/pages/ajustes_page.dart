import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

class AjustesPage extends StatefulWidget {
  const AjustesPage({
    required this.modoOscuro,
    required this.onCambiarModoOscuro,
    required this.onCargarDatosPrueba,
    required this.onVaciarDatos,
    super.key,
  });

  final bool modoOscuro;
  final ValueChanged<bool> onCambiarModoOscuro;
  final VoidCallback onCargarDatosPrueba;
  final VoidCallback onVaciarDatos;

  @override
  State<AjustesPage> createState() => _AjustesPageState();
}

class _AjustesPageState extends State<AjustesPage> {
  late bool _modoOscuro;

  @override
  void initState() {
    super.initState();
    _modoOscuro = widget.modoOscuro;
  }

  void _mostrarMensaje(String mensaje) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(mensaje)));
  }

  Future<bool> _confirmarAccion({
    required String titulo,
    required String contenido,
    required String textoConfirmar,
  }) async {
    final confirmar = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(titulo),
        content: Text(contenido),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(textoConfirmar),
          ),
        ],
      ),
    );
    return confirmar == true;
  }

  Future<void> _cargarDatosPrueba() async {
    final confirmar = await _confirmarAccion(
      titulo: 'Cargar datos de prueba',
      contenido: 'Se añadirán ejemplos de ingresos y gastos. Los datos actuales se sustituirán.',
      textoConfirmar: 'Cargar',
    );
    if (!mounted || !confirmar) {
      return;
    }
    widget.onCargarDatosPrueba();
    _mostrarMensaje('Datos de prueba cargados');
  }

  Future<void> _vaciarDatos() async {
    final confirmar = await _confirmarAccion(
      titulo: 'Vaciar todos los datos',
      contenido: 'Se eliminarán todos los ingresos y gastos.',
      textoConfirmar: 'Vaciar',
    );
    if (!mounted || !confirmar) {
      return;
    }
    widget.onVaciarDatos();
    _mostrarMensaje('Todos los datos han sido eliminados');
  }

  Future<void> _confirmarSalir() async {
    final salir = await _confirmarAccion(
      titulo: 'Salir de la aplicación',
      contenido: '¿Seguro que deseas cerrar Control de Gastos?',
      textoConfirmar: 'Salir',
    );
    if (!mounted || !salir) {
      return;
    }
    SystemNavigator.pop();
  }

  void _mostrarAcercaDe() {
    showAboutDialog(
      context: context,
      applicationName: 'Control de Gastos',
      applicationVersion: '1.0.0',
      applicationIcon: const Icon(Icons.account_balance_wallet, size: 48),
      children: const [
        Text('Aplicación desarrollada por Aitor García Rosendo.'),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ajustes')),
      body: ListView(
        children: [
          SwitchListTile(
            secondary: const Icon(Icons.dark_mode),
            title: const Text('Modo oscuro'),
            subtitle: const Text('Cambia el aspecto visual de la aplicación'),
            value: _modoOscuro,
            onChanged: (valor) {
              setState(() => _modoOscuro = valor);
              widget.onCambiarModoOscuro(valor);
            },
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.science),
            title: const Text('Cargar datos de prueba'),
            subtitle: const Text('Añade ejemplos de ingresos y gastos'),
            trailing: const Icon(Icons.chevron_right),
            onTap: _cargarDatosPrueba,
          ),
          ListTile(
            leading: const Icon(Icons.delete_sweep, color: Colors.red),
            title: const Text('Vaciar todos los datos'),
            subtitle: const Text('Elimina ingresos y gastos'),
            trailing: const Icon(Icons.chevron_right),
            onTap: _vaciarDatos,
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.info_outline),
            title: const Text('Acerca de'),
            subtitle: const Text('Información de la aplicación'),
            trailing: const Icon(Icons.chevron_right),
            onTap: _mostrarAcercaDe,
          ),
          ListTile(
            leading: const Icon(Icons.exit_to_app, color: Colors.red),
            title: const Text('Salir'),
            subtitle: const Text('Cerrar la aplicación'),
            trailing: const Icon(Icons.chevron_right),
            onTap: _confirmarSalir,
          ),
        ],
      ),
    );
  }
}
