// Este es un test básico de widgets en Flutter.
//
// Para realizar una interacción con un widget en tu prueba, usa la utilidad
// WidgetTester del paquete flutter_test. Por ejemplo, puedes enviar gestos
// de toque y desplazamiento. También puedes usar WidgetTester para buscar
// widgets hijos en el árbol de widgets, leer texto y verificar que los
// valores de las propiedades de los widgets sean correctos.

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:university_app/main.dart';

void main() {
  testWidgets('Prueba de humo de la App', (WidgetTester tester) async {
    await tester.pumpWidget(const ProviderScope(child: UniversityApp()));

    expect(find.text('Universidades'), findsOneWidget);
  });
}
