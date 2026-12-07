import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/core/utils/validators.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Validators.phone', () {
    test('rejects empty', () => expect(Validators.phone(''), isNotNull));
    test('rejects letters', () => expect(Validators.phone('55ab1234'), isNotNull));
    test('accepts digits', () => expect(Validators.phone('55123456'), isNull));
  });

  group('Validators.phoneFor', () {
    test('Saudi numbers need 9 digits', () {
      expect(Validators.phoneFor(Country.saudi)('55123456'), isNotNull);
      expect(Validators.phoneFor(Country.saudi)('551234567'), isNull);
    });

    test('Kuwaiti numbers need 8 digits', () {
      expect(Validators.phoneFor(Country.kuwait)('551234567'), isNotNull);
      expect(Validators.phoneFor(Country.kuwait)('55123456'), isNull);
    });
  });

  group('Validators.password', () {
    test('rejects short password', () => expect(Validators.password('123'), isNotNull));
    test('accepts 6+ chars', () => expect(Validators.password('123456'), isNull));
  });

  group('Validators.newPassword', () {
    test('needs at least 8 characters (Figma hint)', () {
      expect(Validators.newPassword('1234567'), isNotNull);
      expect(Validators.newPassword('12345678'), isNull);
    });
  });

  group('Validators.fullName', () {
    test('rejects too short names', () => expect(Validators.fullName('خ'), isNotNull));
    test('accepts a full name', () => expect(Validators.fullName('خالد العنزي'), isNull));
  });
}
