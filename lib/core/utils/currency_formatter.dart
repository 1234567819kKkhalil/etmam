import 'package:etmam/core/constants/countries.dart';
import 'package:intl/intl.dart';

/// المكان الوحيد اللي بينسّق فيه السعر بالتطبيق.
/// المبلغ الصحيح بيطلع بدون فواصل عشرية (64,000 د.ك)،
/// والكسور بتطلع حسب عملة الدولة (الدينار 3 خانات، الريال 2).
abstract final class CurrencyFormatter {
  static String format(num amount, Country country) => '${digits(amount, country)} ${country.currencySymbol}';

  /// الرقم لحاله بدون العملة (450,000).
  static String digits(num amount, Country country) {
    final isWhole = amount % 1 == 0;
    final formatter = NumberFormat.decimalPatternDigits(
      locale: 'en',
      decimalDigits: isWhole ? 0 : country.decimals,
    );
    return formatter.format(amount);
  }

  /// صيغة مختصرة بالعربي مثل فيجما: 500، 1 ألف، 5 آلاف، 20 ألف، 1.2 مليون.
  static String compact(num amount) {
    if (amount >= 1000000) return '${_trim(amount / 1000000)} مليون';
    if (amount >= 1000) {
      final thousands = amount / 1000;
      final unit = thousands >= 3 && thousands <= 10 && thousands % 1 == 0 ? 'آلاف' : 'ألف';
      return '${_trim(thousands)} $unit';
    }
    return _trim(amount);
  }

  /// نطاق سعر مختصر («1.2 – 1.5 مليون»).
  static String compactRange(num from, num to) {
    if (from >= 1000000 && to >= 1000000) return '${_trim(from / 1000000)} – ${_trim(to / 1000000)} مليون';
    return '${compact(from)} – ${compact(to)}';
  }

  static String _trim(num value) {
    final fixed = value.toStringAsFixed(1);
    return fixed.endsWith('.0') ? fixed.substring(0, fixed.length - 2) : fixed;
  }
}
