import 'package:etmam/core/utils/password_rules.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('PasswordRules', () {
    test('needs at least 8 characters', () {
      expect(const PasswordRules('Abc1234', '').hasMinLength, isFalse);
      expect(const PasswordRules('Abc12345', '').hasMinLength, isTrue);
    });

    test('needs an uppercase letter and a number', () {
      expect(const PasswordRules('abcdefg1', '').hasUpperAndDigit, isFalse);
      expect(const PasswordRules('Abcdefgh', '').hasUpperAndDigit, isFalse);
      expect(const PasswordRules('Abcdefg1', '').hasUpperAndDigit, isTrue);
    });

    test('both passwords must match and not be empty', () {
      expect(const PasswordRules('', '').matches, isFalse);
      expect(const PasswordRules('Abcdefg1', 'Abcdefg2').matches, isFalse);
      expect(const PasswordRules('Abcdefg1', 'Abcdefg1').matches, isTrue);
    });

    test('is valid only when every rule passes', () {
      expect(const PasswordRules('Abcdefg1', 'Abcdefg1').isValid, isTrue);
      expect(const PasswordRules('abcdefg1', 'abcdefg1').isValid, isFalse);
    });
  });
}
