import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/core/utils/currency_formatter.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('CurrencyFormatter', () {
    test('whole KWD amount has no decimals', () {
      expect(CurrencyFormatter.format(64000, Country.kuwait), '64,000 د.ك');
    });

    test('SAR fraction uses 2 decimals', () {
      expect(CurrencyFormatter.format(1250.5, Country.saudi), '1,250.50 ر.س');
    });

    test('KWD fraction uses 3 decimals', () {
      expect(CurrencyFormatter.format(12.5, Country.kuwait), '12.500 د.ك');
    });
  });
}
