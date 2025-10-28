class UserModel {
  String email;
  String password;

  UserModel({required this.email, required this.password});

  bool validateEmail() {
    final regex = RegExp(r'^[\w\.-]+@[\w\.-]+\.\w+$');
    return regex.hasMatch(email);
  }

  bool validatePassword() {
    return password.length >= 6;
  }
}
