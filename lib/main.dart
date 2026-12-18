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
        scaffoldBackgroundColor: const Color(0xFF100B10),
        canvasColor: const Color(0xFF20151B),
        primaryColor: const Color(0xFFFF8A3D),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFFFF8A3D),
          onPrimary: Color(0xFF24100A),
          secondary: Color(0xFFC3394D),
          onSecondary: Color(0xFFFFF0E8),
          tertiary: Color(0xFF9B628E),
          onTertiary: Color(0xFF1D101A),
          surface: Color(0xFF20151B),
          onSurface: Color(0xFFFFF0E8),
          surfaceContainerHighest: Color(0xFF35232D),
          error: Color(0xFFFF6B64),
          onError: Color(0xFF250807),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF1A0F16),
          foregroundColor: Color(0xFFFFF0E8),
          elevation: 0,
          centerTitle: true,
        ),
        cardTheme: const CardThemeData(
          color: Color(0xFF251820),
          elevation: 2,
          margin: EdgeInsets.all(0),
        ),
        textTheme: ThemeData.dark().textTheme.apply(
          bodyColor: const Color(0xFFFFF0E8),
          displayColor: const Color(0xFFFFA45E),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: const Color(0xFF30212A),
          hintStyle: const TextStyle(color: Color(0xFFD7C2C5)),
          labelStyle: const TextStyle(color: Color(0xFFF0D8D2)),
          floatingLabelStyle: const TextStyle(
            color: Color(0xFFFFA45E),
            fontWeight: FontWeight.bold,
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Color(0xFFA53A4C), width: 1.5),
            borderRadius: BorderRadius.circular(18),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Color(0xFFFF8A3D), width: 2),
            borderRadius: BorderRadius.circular(18),
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFFF8A3D),
            foregroundColor: const Color(0xFF24100A),
            textStyle: const TextStyle(fontWeight: FontWeight.bold),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(24),
            ),
          ),
        ),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            foregroundColor: const Color(0xFFFFF0E8),
            side: const BorderSide(color: Color(0xFFFF8A3D)),
          ),
        ),
        bottomNavigationBarTheme: const BottomNavigationBarThemeData(
          backgroundColor: Color(0xFF1A0F16),
          selectedItemColor: Color(0xFFFFA45E),
          unselectedItemColor: Color(0xFFD7C2C5),
        ),
        checkboxTheme: const CheckboxThemeData(
          fillColor: WidgetStatePropertyAll(Color(0xFFC3394D)),
          checkColor: WidgetStatePropertyAll(Color(0xFFFFF0E8)),
        ),
        dividerTheme: const DividerThemeData(color: Color(0xFF63303E)),
        snackBarTheme: const SnackBarThemeData(
          backgroundColor: Color(0xFF38202A),
          contentTextStyle: TextStyle(
            color: Color(0xFFFFF0E8),
            fontWeight: FontWeight.w600,
          ),
          behavior: SnackBarBehavior.floating,
        ),
        switchTheme: SwitchThemeData(
          thumbColor: const WidgetStatePropertyAll(Color(0xFFFFF0E8)),
          trackColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) {
              return const Color(0xFFC3394D);
            }
            return const Color(0xFF5A424B);
          }),
        ),
        popupMenuTheme: const PopupMenuThemeData(
          color: Color(0xFF30212A),
          textStyle: TextStyle(color: Color(0xFFFFF0E8)),
        ),
        dialogTheme: const DialogThemeData(
          backgroundColor: Color(0xFF251820),
          titleTextStyle: TextStyle(
            color: Color(0xFFFFF0E8),
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
          contentTextStyle: TextStyle(color: Color(0xFFF0D8D2)),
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
    final ganondorfEmber = const Color(0xFFFFA45E);
    final ganondorfMuted = const Color(0xFFF0D8D2);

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
                color: isDark ? ganondorfEmber : const Color(0xFF355B43),
              ),
              const SizedBox(height: 30),
              Text(
                'Bienvenido',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: isDark ? ganondorfEmber : const Color(0xFF355B43),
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
                isDark
                    ? 'assests/images/red_rupee.png'
                    : 'assests/images/green_rupee.png',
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
                    ? const Color(0xFFFF8A3D)
                    : const Color(0xFF355B43),
                foregroundColor: isDark
                    ? const Color(0xFF24100A)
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
