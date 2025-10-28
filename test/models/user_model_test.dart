import 'package:flutter_test/flutter_test.dart';
import 'package:projeto4_testes/models/user_model.dart';

void main() {
  group('UserModel Testes Unitários', () {
    test('TU-01: Deve retornar false para e-mail inválido', () {
      final user = UserModel(email: 'invalido@', password: '123456');
      expect(user.validateEmail(), isFalse);
    });

    test('TU-02: Deve retornar true para senha com 6 ou mais caracteres', () {
      final user = UserModel(email: 'teste@email.com', password: '123456');
      expect(user.validatePassword(), isTrue);
    });
  });
}
