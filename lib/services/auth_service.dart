import '../models/user_model.dart';

class AuthService {
  bool login(UserModel user) {
    if (!user.validateEmail() || !user.validatePassword()) {
      return false;
    }
    return true; // Simulação de login bem-sucedido
  }
}
