import 'package:flutter_test/flutter_test.dart';
import 'package:projeto4_testes/models/user_model.dart';
import 'package:projeto4_testes/services/auth_service.dart';

void main() {
  group('AuthService Testes Unitários', () {
    test('TU-03: Login deve falhar com e-mail inválido', () {
      final auth = AuthService();
      final user = UserModel(email: 'teste@', password: '123456');
      expect(auth.login(user), isFalse);
    });

    test('TU-04: Login deve ter sucesso com dados válidos', () {
      final auth = AuthService();
      final user = UserModel(email: 'teste@exemplo.com', password: '123456');
      expect(auth.login(user), isTrue);
    });
  });
}
