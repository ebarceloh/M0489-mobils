// Test minim de l'app: comprova que l'app arrenca i mostra el titol.
// El test de comptador per defecte no serveix per a aquesta app
// (no hi ha cap comptador ni els textos '0' / '1').

import 'package:flutter_test/flutter_test.dart';

import 'package:barca/main.dart';

void main() {
  testWidgets('L\'app mostra el titol Els 11 del Barça',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Els 11 del Barça'), findsOneWidget);
  });
}
