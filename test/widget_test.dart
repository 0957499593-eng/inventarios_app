import 'package:flutter_test/flutter_test.dart';
import 'package:inventarios_app/main.dart';

void main() {
  testWidgets('Renderiza pantalla inicial con título de inventarios',
      (WidgetTester tester) async {
    await tester.pumpWidget(const InventariosApp());
    expect(find.text('Gestión de Inventarios'), findsOneWidget);
    expect(find.text('Control de Bodega e Inventarios'), findsOneWidget);
  });
}
