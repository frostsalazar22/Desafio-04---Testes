import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projeto4_testes/screens/login_screen.dart';

void main() {
  testWidgets('TW-01: Deve exibir erro ao submeter campos vazios',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: LoginScreen()));

    await tester.tap(find.byKey(const Key('loginButton')));
    await tester.pump();

    expect(find.text('Campo obrigatório'), findsNWidgets(2));
  });

  testWidgets('TW-02: Deve exibir mensagem de sucesso no login',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: LoginScreen()));

    await tester.enterText(find.byKey(const Key('emailField')), 'teste@exemplo.com');
    await tester.enterText(find.byKey(const Key('passwordField')), '123456');
    await tester.tap(find.byKey(const Key('loginButton')));
    await tester.pump();

    expect(find.text('Login realizado com sucesso!'), findsOneWidget);
  });
}
