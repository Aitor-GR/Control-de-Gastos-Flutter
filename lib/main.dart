import 'package:material_ui/material_ui.dart';

import 'models/movimiento.dart';
import 'pages/gastos_page.dart';
import 'pages/ingresos_page.dart';
import 'pages/nuevo_movimiento_page.dart';
import 'pages/resumen_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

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
      home: const InicioPage(),
    );
  }
}

class InicioPage extends StatefulWidget {
  const InicioPage({super.key});

  @override
  State<InicioPage> createState() => _InicioPageState();
}

class _InicioPageState extends State<InicioPage> {
  int _selectedIndex = 0;
  final List<Ingreso> _ingresos = [];
  final List<Gasto> _gastos = [];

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
    return switch (_selectedIndex) {
      0 => Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.account_balance_wallet,
                size: 80,
                color: Color(0xFF355B43),
              ),
              const SizedBox(height: 30),
              const Text(
                'Bienvenido',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF355B43),
                  letterSpacing: 1.5,
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Gestiona tus gastos personales\n'
                'de forma sencilla y eficiente.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 20, color: Color(0xFF7A6248)),
              ),
              const SizedBox(height: 100),
              Image.asset(
                'assests/images/logoinicio.png',
                width: 180,
                height: 180,
                fit: BoxFit.cover,
              ),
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
                backgroundColor: const Color(0xFF355B43),
                foregroundColor: Colors.white,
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
            setState(() {
              _selectedIndex = index;
            });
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
