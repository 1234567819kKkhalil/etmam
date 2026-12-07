import 'package:etmam/core/constants/countries.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Country.fromCode', () {
    test('finds Saudi by code', () => expect(Country.fromCode('SA'), Country.saudi));
    test('falls back to Kuwait for unknown or null', () {
      expect(Country.fromCode('XX'), Country.kuwait);
      expect(Country.fromCode(null), Country.kuwait);
    });
  });
}
