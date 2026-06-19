class Validators {
  Validators._();

  static bool isValidEmail(String value) {
    final email = value.trim();
    if (email.isEmpty) return false;
    final regex = RegExp(r'^[\w-.]+@([\w-]+\.)+[\w-]{2,}$');
    return regex.hasMatch(email);
  }

  static bool isValidPassword(String value) => value.length >= 6;

  static bool isValidName(String value) => value.trim().length >= 2;
}
