/// شروط كلمة المرور الجديدة (فيجما 12 · كلمة جديدة):
/// 8 أحرف على الأقل، حرف كبير ورقم، والكلمتين متطابقتين.
final class PasswordRules {
  const PasswordRules(this.password, this.confirmation);

  final String password;
  final String confirmation;

  static const int minLength = 8;

  static final RegExp _upper = RegExp('[A-Z]');
  static final RegExp _digit = RegExp('[0-9]');

  bool get hasMinLength => password.length >= minLength;

  bool get hasUpperAndDigit => _upper.hasMatch(password) && _digit.hasMatch(password);

  bool get matches => password.isNotEmpty && password == confirmation;

  bool get isValid => hasMinLength && hasUpperAndDigit && matches;
}
