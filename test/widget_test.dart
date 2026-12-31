import 'package:flutter_test/flutter_test.dart';
import 'package:inventarios_app/main.dart';
void main() {
testWidgets('Renderiza prototipo navegable con productos, categorías y movimientos',
(WidgetTester tester) async {
await tester.pumpWidget(const InventariosApp());
await tester.pumpAndSettle();
expect(find.text('Inventario de Bodega'), findsOneWidget);
expect(find.text('Teclado Mecánico RGB'), findsOneWidget);
await tester.tap(find.text('Categorías'));
await tester.pumpAndSettle();
expect(find.text('Periféricos'), findsOneWidget);
});
}
