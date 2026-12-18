import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import 'models/movimiento.dart';
import 'pages/ajustes_page.dart';
import 'pages/gastos_page.dart';
import 'pages/ingresos_page.dart';
import 'pages/nuevo_movimiento_page.dart';
import 'pages/resumen_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool _modoOscuro = false;

  void _cambiarModoOscuro(bool valor) {
    setState(() => _modoOscuro = valor);
  }

  @override
  Widget build(BuildContext context) {
    const parchment = Color(0xFFF4F0DC);
    const forestGreen = Color(0xFF355B43);
    const deepGreen = Color(0xFF1F402E);
    const goldenLeaf = Color(0xFFC9A96E);
    const leafGreen = Color(0xFF78A64B);
    const softBrown = Color(0xFF7A6248);

    return MaterialApp(
      title: 'Control de Gastos',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        scaffoldBackgroundColor: parchment,
        canvasColor: const Color(0xFFFFFCEF),
        primaryColor: forestGreen,
        colorScheme: const ColorScheme.light(
          primary: forestGreen,
          onPrimary: Colors.white,
          secondary: leafGreen,
          surface: Color(0xFFFFFCEF),
          error: Color(0xFFB65C43),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: deepGreen,
          foregroundColor: parchment,
          elevation: 0,
          centerTitle: true,
        ),
        textTheme: ThemeData.light().textTheme.apply(
          bodyColor: deepGreen,
          displayColor: forestGreen,
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: const Color(0xFFFFFCEF),
          labelStyle: const TextStyle(color: softBrown),
          floatingLabelStyle: const TextStyle(
            color: forestGreen,
            fontWeight: FontWeight.bold,
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: goldenLeaf, width: 1.5),
            borderRadius: BorderRadius.circular(18),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: forestGreen, width: 2),
            borderRadius: BorderRadius.circular(18),
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: forestGreen,
            foregroundColor: Colors.white,
            textStyle: const TextStyle(fontWeight: FontWeight.bold),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(24),
            ),
          ),
        ),
        bottomNavigationBarTheme: const BottomNavigationBarThemeData(
          backgroundColor: Color(0xFFF1EACB),
          selectedItemColor: forestGreen,
          unselectedItemColor: softBrown,
        ),
        checkboxTheme: const CheckboxThemeData(
          fillColor: WidgetStatePropertyAll(leafGreen),
          checkColor: WidgetStatePropertyAll(Colors.white),
        ),
        dividerTheme: const DividerThemeData(color: goldenLeaf),
        snackBarTheme: const SnackBarThemeData(
          backgroundColor: deepGreen,
          contentTextStyle: TextStyle(color: parchment),
          behavior: SnackBarBehavior.floating,
        ),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0B100C),
        canvasColor: const Color(0xFF151B16),
        primaryColor: const Color(0xFFD4A72C),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFFD4A72C),
          onPrimary: Color(0xFF17110A),
          secondary: Color(0xFF9A2F25),
          onSecondary: Color(0xFFF7EBD0),
          surface: Color(0xFF151B16),
          onSurface: Color(0xFFF2E7C9),
          surfaceContainerHighest: Color(0xFF222B23),
          error: Color(0xFFE05A4F),
          onError: Color(0xFF120706),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF171E18),
          foregroundColor: Color(0xFFF2E7C9),
          elevation: 0,
          centerTitle: true,
        ),
        cardTheme: const CardThemeData(
          color: Color(0xFF1C241D),
          elevation: 2,
          margin: EdgeInsets.all(0),
        ),
        textTheme: ThemeData.dark().textTheme.apply(
          bodyColor: const Color(0xFFF2E7C9),
          displayColor: const Color(0xFFD4A72C),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: const Color(0xFF222B23),
          hintStyle: const TextStyle(color: Color(0xFFC8BA9B)),
          labelStyle: const TextStyle(color: Color(0xFFE0CF9B)),
          floatingLabelStyle: const TextStyle(
            color: Color(0xFFD4A72C),
            fontWeight: FontWeight.bold,
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Color(0xFF8C782C), width: 1.5),
            borderRadius: BorderRadius.circular(18),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Color(0xFFD4A72C), width: 2),
            borderRadius: BorderRadius.circular(18),
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFD4A72C),
            foregroundColor: const Color(0xFF17110A),
            textStyle: const TextStyle(fontWeight: FontWeight.bold),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(24),
            ),
          ),
        ),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            foregroundColor: const Color(0xFFF2E7C9),
            side: const BorderSide(color: Color(0xFFD4A72C)),
          ),
        ),
        bottomNavigationBarTheme: const BottomNavigationBarThemeData(
          backgroundColor: Color(0xFF171E18),
          selectedItemColor: Color(0xFFD4A72C),
          unselectedItemColor: Color(0xFFC8BA9B),
        ),
        checkboxTheme: const CheckboxThemeData(
          fillColor: WidgetStatePropertyAll(Color(0xFF9A2F25)),
          checkColor: WidgetStatePropertyAll(Color(0xFFF7EBD0)),
        ),
        dividerTheme: const DividerThemeData(color: Color(0xFF5B4A25)),
        snackBarTheme: const SnackBarThemeData(
          backgroundColor: Color(0xFF2A2118),
          contentTextStyle: TextStyle(
            color: Color(0xFFF7EBD0),
            fontWeight: FontWeight.w600,
          ),
          behavior: SnackBarBehavior.floating,
        ),
        switchTheme: SwitchThemeData(
          thumbColor: const WidgetStatePropertyAll(Color(0xFFF2E7C9)),
          trackColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) {
              return const Color(0xFFD4A72C);
            }
            return const Color(0xFF4A5049);
          }),
        ),
        popupMenuTheme: const PopupMenuThemeData(
          color: Color(0xFF222B23),
          textStyle: TextStyle(color: Color(0xFFF2E7C9)),
        ),
        dialogTheme: const DialogThemeData(
          backgroundColor: Color(0xFF1C241D),
          titleTextStyle: TextStyle(
            color: Color(0xFFF2E7C9),
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
          contentTextStyle: TextStyle(color: Color(0xFFE4D7B9)),
        ),
      ),
      themeMode: _modoOscuro ? ThemeMode.dark : ThemeMode.light,
      home: InicioPage(
        modoOscuro: _modoOscuro,
        onCambiarModoOscuro: _cambiarModoOscuro,
      ),
    );
  }
}

class InicioPage extends StatefulWidget {
  const InicioPage({
    required this.modoOscuro,
    required this.onCambiarModoOscuro,
    super.key,
  });

  final bool modoOscuro;
  final ValueChanged<bool> onCambiarModoOscuro;

  @override
  State<InicioPage> createState() => _InicioPageState();
}

class _InicioPageState extends State<InicioPage> {
  int _selectedIndex = 0;
  final List<Ingreso> _ingresos = [];
  final List<Gasto> _gastos = [];

  void _cargarDatosPrueba() {
    setState(() {
      _ingresos
        ..clear()
        ..addAll([
          Ingreso(
            descripcion: 'Nómina diciembre',
            importe: 1850,
            categoria: 'Salario',
            fecha: DateTime(2026, 12, 1),
            cobrado: true,
          ),
          Ingreso(
            descripcion: 'Alquiler garaje',
            importe: 150,
            categoria: 'Alquileres',
            fecha: DateTime(2026, 12, 5),
            cobrado: true,
          ),
          Ingreso(
            descripcion: 'Dividendos',
            importe: 75.50,
            categoria: 'Inversiones',
            fecha: DateTime(2026, 12, 10),
            cobrado: false,
          ),
          Ingreso(
            descripcion: 'Regalo cumpleaños',
            importe: 100,
            categoria: 'Regalos',
            fecha: DateTime(2026, 12, 12),
            cobrado: true,
          ),
        ]);
      _gastos
        ..clear()
        ..addAll([
          Gasto(
            descripcion: 'Alquiler',
            importe: 650,
            categoria: 'Vivienda',
            fecha: DateTime(2026, 12, 2),
            pagado: true,
          ),
          Gasto(
            descripcion: 'Compra supermercado',
            importe: 92.35,
            categoria: 'Alimentación',
            fecha: DateTime(2026, 12, 8),
            pagado: true,
          ),
          Gasto(
            descripcion: 'Metro mensual',
            importe: 54,
            categoria: 'Transporte',
            fecha: DateTime(2026, 12, 11),
            pagado: false,
          ),
          Gasto(
            descripcion: 'Suscripción streaming',
            importe: 15.99,
            categoria: 'Ocio',
            fecha: DateTime(2026, 12, 15),
            pagado: false,
          ),
        ]);
    });
  }

  void _vaciarDatos() {
    setState(() {
      _gastos.clear();
      _ingresos.clear();
    });
  }

  Future<void> _confirmarSalir() async {
    final salir = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Salir de la aplicación'),
        content: const Text('¿Seguro que deseas cerrar Control de Gastos?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Salir'),
          ),
        ],
      ),
    );
    if (salir == true && mounted) {
      SystemNavigator.pop();
    }
  }

  Future<void> _crearMovimiento({required bool esIngreso}) async {
    final movimiento = await Navigator.push<Movimiento>(
      context,
      MaterialPageRoute(
        builder: (context) => NuevoMovimientoPage(esIngreso: esIngreso),
      ),
    );

    if (!mounted || movimiento == null) {
      return;
    }

    setState(() {
      if (movimiento is Ingreso) {
        _ingresos.add(movimiento);
      } else if (movimiento is Gasto) {
        _gastos.add(movimiento);
      }
    });
  }

  Future<void> _editarMovimiento({
    required bool esIngreso,
    required int index,
  }) async {
    final Movimiento movimiento = esIngreso ? _ingresos[index] : _gastos[index];
    final movimientoEditado = await Navigator.push<Movimiento>(
      context,
      MaterialPageRoute(
        builder: (context) =>
            NuevoMovimientoPage(esIngreso: esIngreso, movimiento: movimiento),
      ),
    );

    if (!mounted || movimientoEditado == null) {
      return;
    }

    setState(() {
      if (movimientoEditado is Ingreso) {
        _ingresos[index] = movimientoEditado;
      } else if (movimientoEditado is Gasto) {
        _gastos[index] = movimientoEditado;
      }
    });
  }

  Widget _buildBody() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final ganondorfGold = const Color(0xFFD4A72C);
    final ganondorfMuted = const Color(0xFFE4D7B9);

    return switch (_selectedIndex) {
      0 => Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 20),
              Icon(
                Icons.account_balance_wallet,
                size: 80,
                color: isDark ? ganondorfGold : const Color(0xFF355B43),
              ),
              const SizedBox(height: 30),
              Text(
                'Bienvenido',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: isDark ? ganondorfGold : const Color(0xFF355B43),
                  letterSpacing: 1.5,
                ),
              ),
              const SizedBox(height: 20),
              Text(
                'Gestiona tus gastos personales\n'
                'de forma sencilla y eficiente.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 20,
                  color: isDark ? ganondorfMuted : const Color(0xFF7A6248),
                ),
              ),
              const SizedBox(height: 50),
              Image.asset(
                'assests/images/logoinicio.png',
                width: 180,
                height: 180,
                fit: BoxFit.cover,
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
      1 => IngresosPage(
        ingresos: _ingresos,
        onDelete: (ingreso) => setState(() => _ingresos.remove(ingreso)),
        onEdit: (index) => _editarMovimiento(esIngreso: true, index: index),
      ),
      2 => GastosPage(
        gastos: _gastos,
        onDelete: (gasto) => setState(() => _gastos.remove(gasto)),
        onEdit: (index) => _editarMovimiento(esIngreso: false, index: index),
      ),
      3 => ResumenPage(ingresos: _ingresos, gastos: _gastos),
      _ => const Center(child: Text('Ajustes')),
    };
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: _selectedIndex == 1 || _selectedIndex == 2
            ? null
            : AppBar(
                title: Text(switch (_selectedIndex) {
                  3 => 'Resumen',
                  4 => 'Ajustes',
                  _ => 'Control de Gastos',
                }),
                foregroundColor: const Color(0xFFF4F0DC),
                actions: _selectedIndex == 0
                    ? [
                        IconButton(
                          tooltip: 'Salir',
                          icon: const Icon(Icons.exit_to_app),
                          onPressed: _confirmarSalir,
                        ),
                      ]
                    : null,
                bottom: _selectedIndex == 3
                    ? const TabBar(
                        labelColor: Colors.white,
                        unselectedLabelColor: Colors.white70,
                        indicatorColor: Colors.white,
                        tabs: [
                          Tab(icon: Icon(Icons.list_alt), text: 'Listado'),
                          Tab(icon: Icon(Icons.pie_chart), text: 'Gráficas'),
                        ],
                      )
                    : null,
              ),
        body: _buildBody(),
        floatingActionButton: _selectedIndex == 1 || _selectedIndex == 2
            ? FloatingActionButton(
                onPressed: () =>
                    _crearMovimiento(esIngreso: _selectedIndex == 1),
                backgroundColor: isDark
                    ? const Color(0xFFD4A72C)
                    : const Color(0xFF355B43),
                foregroundColor: isDark
                    ? const Color(0xFF17110A)
                    : Colors.white,
                tooltip: _selectedIndex == 1 ? 'Nuevo ingreso' : 'Nuevo gasto',
                child: const Icon(Icons.add),
              )
            : null,
        bottomNavigationBar: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          currentIndex: _selectedIndex,
          showSelectedLabels: true,
          showUnselectedLabels: true,
          onTap: (index) {
            if (index == 4) {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => AjustesPage(
                    modoOscuro: widget.modoOscuro,
                    onCambiarModoOscuro: widget.onCambiarModoOscuro,
                    onCargarDatosPrueba: _cargarDatosPrueba,
                    onVaciarDatos: _vaciarDatos,
                  ),
                ),
              );
              return;
            }
            setState(() => _selectedIndex = index);
          },
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Inicio'),
            BottomNavigationBarItem(
              icon: Icon(Icons.savings),
              label: 'Ingresos',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.receipt_long),
              label: 'Gastos',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.bar_chart),
              label: 'Resumen',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.settings),
              label: 'Ajustes',
            ),
          ],
        ),
      ),
    );
  }
}
