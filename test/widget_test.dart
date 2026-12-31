import 'package:flutter_test/flutter_test.dart';
import 'package:inventarios_app/main.dart';
void main() {
testWidgets('Renderiza galería de átomos', (WidgetTester tester) async {
await tester.pumpWidget(const InventariosApp());
expect(find.text('Galería de Átomos - Inventarios'), findsOneWidget);
expect(find.text('Stock OK'), findsOneWidget);
});
}
