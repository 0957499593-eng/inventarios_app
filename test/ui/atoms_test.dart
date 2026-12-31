import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:inventarios_app/ui/ui.dart';
void main() {
testWidgets('AppButton dispara onPressed cuando está habilitado', (tester) async {
var pressed = false;
await tester.pumpWidget(
MaterialApp(
home: Scaffold(
body: AppButton(
label: 'Registrar',
onPressed: () => pressed = true,
),
),
),
);
await tester.tap(find.text('Registrar'));
expect(pressed, isTrue);
});
testWidgets('AppBadge muestra su etiqueta', (tester) async {
await tester.pumpWidget(
const MaterialApp(
home: Scaffold(
body: AppBadge(label: 'Bajo Stock', variant: AppBadgeVariant.warning),
),
),
);
expect(find.text('Bajo Stock'), findsOneWidget);
});
}
