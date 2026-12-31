import 'package:flutter_test/flutter_test.dart';
import 'package:inventarios_app/main.dart';
void main() {
testWidgets('Renderiza pantalla de login al iniciar sin sesión',
(WidgetTester tester) async {
await tester.pumpWidget(const InventariosApp());
await tester.pumpAndSettle();
expect(find.text('Gestión de Inventarios'), findsOneWidget);
expect(find.text('Iniciar sesión'), findsOneWidget);
});
}
