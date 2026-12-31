import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:inventarios_app/ui/ui.dart';

void main() {
  testWidgets('ProductoCardOrganism muestra badge Bajo Stock y botones solo si canEdit=true',
      (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: ProductoCardOrganism(
            sku: 'SKU-01',
            nombre: 'Monitor LED',
            categoriaNombre: 'Pantallas',
            precio: 150.0,
            stockActual: 2,
            stockMinimo: 5,
            canEdit: false,
          ),
        ),
      ),
    );

    expect(find.text('Bajo (2)'), findsOneWidget);
    expect(find.byIcon(Icons.edit_outlined), findsNothing);
    expect(find.byIcon(Icons.delete_outline), findsNothing);
  });
}
