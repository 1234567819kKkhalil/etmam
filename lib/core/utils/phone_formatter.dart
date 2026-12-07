import 'package:etmam/core/constants/countries.dart';

/// عرض رقم دولي بشكل مقروء («+966551234567» ← «+966 55 123 4567»).
abstract final class PhoneFormatter {
  static String display(String phone) {
    final digits = phone.replaceAll(RegExp('[^0-9+]'), '');
    for (final country in Country.values) {
      if (!digits.startsWith(country.dialCode)) continue;
      final local = digits.substring(country.dialCode.length);
      return '${country.dialCode} ${_group(local)}';
    }
    return phone;
  }

  /// 9 أرقام: 2-3-4 (السعودية والإمارات)، 8 أرقام: 4-4 (الكويت والخليج).
  static String _group(String local) => switch (local.length) {
    9 => '${local.substring(0, 2)} ${local.substring(2, 5)} ${local.substring(5)}',
    8 => '${local.substring(0, 4)} ${local.substring(4)}',
    _ => local,
  };

  /// للواتساب: أرقام بس بدون + (wa.me/966551234567).
  static String digitsOnly(String phone) => phone.replaceAll(RegExp('[^0-9]'), '');
}
