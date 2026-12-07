import 'package:etmam/core/utils/arabic_date.dart';
import 'package:etmam/core/utils/phone_formatter.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('phone numbers display like Figma', () {
    expect(PhoneFormatter.display('+966551234567'), '+966 55 123 4567');
    expect(PhoneFormatter.display('+96550001234'), '+965 5000 1234');
    expect(PhoneFormatter.digitsOnly('+966 55 123 4567'), '966551234567');
  });

  test('dates use Arabic month names with western digits', () {
    expect(ArabicDate.long(DateTime(2026, 11, 4)), '4 نوفمبر 2026');
  });
}
