// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:garciarosendo/main.dart';

void main() {
  testWidgets('El logo de inicio cambia junto con el tema', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    final logoClaro = tester.widget<Image>(find.byType(Image));
    expect(
      (logoClaro.image as AssetImage).assetName,
      'assests/images/green_rupee.png',
    );

    await tester.tap(find.text('Ajustes'));
    await tester.pumpAndSettle();
    await tester.tap(find.byType(SwitchListTile));
    await tester.pumpAndSettle();

    expect(
      tester.widget<MaterialApp>(find.byType(MaterialApp)).themeMode,
      ThemeMode.dark,
    );

    await tester.pageBack();
    await tester.pumpAndSettle();

    final logoOscuro = tester.widget<Image>(find.byType(Image));
    expect(
      (logoOscuro.image as AssetImage).assetName,
      'assests/images/red_rupee.png',
    );
  });

  testWidgets(
    'La navegación ofrece las cinco secciones y permite crear un gasto',
    (WidgetTester tester) async {
      await tester.pumpWidget(const MyApp());

      expect(find.text('Bienvenido'), findsOneWidget);
      expect(find.text('Estadísticas'), findsNothing);
      expect(find.text('Ingresos'), findsOneWidget);
      expect(find.text('Gastos'), findsOneWidget);
      expect(find.text('Resumen'), findsOneWidget);
      expect(find.text('Ajustes'), findsOneWidget);

      await tester.tap(find.text('Gastos'));
      await tester.pumpAndSettle();

      expect(find.text('Todavía no hay gastos.'), findsOneWidget);
      await tester.tap(find.byTooltip('Nuevo gasto'));
      await tester.pumpAndSettle();

      expect(find.text('Nuevo gasto'), findsOneWidget);
      expect(find.text('Descripción'), findsOneWidget);
      expect(find.text('Importe'), findsOneWidget);
      expect(find.text('Categoría'), findsOneWidget);
      expect(find.text('Pagado'), findsOneWidget);
    },
  );

  testWidgets('Ingresos muestra una pantalla vacia', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.text('Ingresos'));
    await tester.pumpAndSettle();

    expect(find.text('Ingresos'), findsNWidgets(2));
    expect(find.text('Todavía no hay ingresos.'), findsOneWidget);
  });

  testWidgets('Resumen permite alternar entre listado y gráficas vacías', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());
    await tester.tap(find.text('Resumen'));
    await tester.pumpAndSettle();

    expect(find.text('Listado'), findsOneWidget);
    expect(find.text('Gráficas'), findsOneWidget);
    expect(find.text('Balance total'), findsOneWidget);

    await tester.tap(find.text('Gráficas'));
    await tester.pumpAndSettle();

    expect(find.text('Ingresos vs Gastos'), findsOneWidget);
    expect(find.text('Gastos por categoría'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Ingresos por categoría'),
      200,
      scrollable: find.byType(Scrollable).last,
    );
    expect(find.text('Ingresos por categoría'), findsOneWidget);
    expect(find.text('Sin datos para mostrar.'), findsNWidgets(2));
  });

  testWidgets('Un ingreso guardado actualiza el balance', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());
    await tester.tap(find.text('Ingresos'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Nuevo ingreso'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextFormField).at(0), 'Sueldo');
    await tester.enterText(find.byType(TextFormField).at(1), '100');
    await tester.tap(find.byType(DropdownButtonFormField<String>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Salario').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Guardar Ingreso'));
    await tester.pumpAndSettle();

    expect(find.text('Sueldo'), findsOneWidget);
    expect(find.text('Pendiente'), findsOneWidget);

    await tester.tap(find.text('Resumen'));
    await tester.pumpAndSettle();
    expect(find.text('+100.00 €'), findsOneWidget);
    expect(find.text('100.00 €'), findsOneWidget);
  });

  testWidgets('Editar un ingreso actualiza la lista y el balance', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());
    await tester.tap(find.text('Ingresos'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Nuevo ingreso'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextFormField).at(0), 'Sueldo');
    await tester.enterText(find.byType(TextFormField).at(1), '100');
    await tester.tap(find.byType(DropdownButtonFormField<String>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Salario').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Guardar Ingreso'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Sueldo'));
    await tester.pumpAndSettle();
    expect(find.text('Editar ingreso'), findsOneWidget);
    expect(
      tester
          .widget<TextFormField>(find.byType(TextFormField).at(0))
          .controller!
          .text,
      'Sueldo',
    );

    await tester.enterText(find.byType(TextFormField).at(0), 'Sueldo nuevo');
    await tester.enterText(find.byType(TextFormField).at(1), '150');
    await tester.tap(find.text('Guardar Ingreso'));
    await tester.pumpAndSettle();

    expect(find.text('Sueldo nuevo'), findsOneWidget);
    await tester.tap(find.text('Resumen'));
    await tester.pumpAndSettle();
    expect(find.text('+150.00 €'), findsOneWidget);
    expect(find.text('150.00 €'), findsOneWidget);

    await tester.tap(find.text('Gráficas'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('Salario: 150.00 € (100%)'),
      200,
      scrollable: find.byType(Scrollable).last,
    );
    expect(find.text('Salario: 150.00 € (100%)'), findsOneWidget);
  });

  testWidgets('Editar un gasto actualiza el listado', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());
    await tester.tap(find.text('Gastos'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Nuevo gasto'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextFormField).at(0), 'Compra');
    await tester.enterText(find.byType(TextFormField).at(1), '12.50');
    await tester.tap(find.byType(DropdownButtonFormField<String>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Alimentación').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Guardar Gasto'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Compra'));
    await tester.pumpAndSettle();
    expect(find.text('Editar gasto'), findsOneWidget);

    await tester.enterText(find.byType(TextFormField).at(0), 'Compra nueva');
    await tester.enterText(find.byType(TextFormField).at(1), '20');
    await tester.tap(find.text('Guardar Gasto'));
    await tester.pumpAndSettle();

    expect(find.text('Compra nueva'), findsOneWidget);
    await tester.tap(find.text('Resumen'));
    await tester.pumpAndSettle();
    expect(find.text('-20.00 €'), findsNWidgets(2));

    await tester.tap(find.text('Gráficas'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('Alimentación: 20.00 € (100%)'),
      200,
      scrollable: find.byType(Scrollable).last,
    );
    expect(find.text('Alimentación: 20.00 € (100%)'), findsOneWidget);
  });

  testWidgets('Guardar valida los campos obligatorios', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());
    await tester.tap(find.text('Gastos'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Nuevo gasto'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Guardar Gasto'));
    await tester.pump();

    expect(find.text('Introduzca una descripción'), findsOneWidget);
    expect(find.text('Introduzca el importe'), findsOneWidget);
    expect(find.text('Seleccione una categoría'), findsOneWidget);
  });

  testWidgets(
    'El gasto aparece en el resumen y se puede conservar al cancelar',
    (WidgetTester tester) async {
      await tester.pumpWidget(const MyApp());
      await tester.tap(find.text('Gastos'));
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Nuevo gasto'));
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(TextFormField).at(0), 'Compra');
      await tester.enterText(find.byType(TextFormField).at(1), '12.50');
      await tester.tap(find.byType(DropdownButtonFormField<String>));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Alimentación').last);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Guardar Gasto'));
      await tester.pumpAndSettle();

      expect(find.text('Compra'), findsOneWidget);
      expect(find.text('Pendiente'), findsOneWidget);

      await tester.tap(find.text('Resumen'));
      await tester.pumpAndSettle();
      expect(find.text('-12.50 €'), findsNWidgets(2));

      await tester.tap(find.text('Gastos'));
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Eliminar gasto'));
      await tester.pumpAndSettle();
      expect(
        find.text('¿Seguro que deseas eliminar "Compra"?'),
        findsOneWidget,
      );
      await tester.tap(find.text('Cancelar'));
      await tester.pumpAndSettle();

      expect(find.text('Compra'), findsOneWidget);

      await tester.tap(find.byTooltip('Eliminar gasto'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Eliminar'));
      await tester.pumpAndSettle();
      expect(find.text('Todavía no hay gastos.'), findsOneWidget);
    },
  );
}
