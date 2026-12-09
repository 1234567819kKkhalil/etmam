import 'package:flutter/services.dart';
import 'package:intl/intl.dart' show NumberFormat;

/// بيكتب الأرقام بفواصل الآلاف وهو عم يكتب (10000 ← 10,000).
class ThousandsFormatter extends TextInputFormatter {
  ThousandsFormatter({this.maxDigits = 12});

  final int maxDigits;

  static final NumberFormat _format = NumberFormat.decimalPattern('en');

  /// الرقم بدون فواصل (null إذا فاضي).
  static int? parse(String text) => int.tryParse(text.replaceAll(',', ''));

  static String format(num value) => _format.format(value);

  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    var digits = newValue.text.replaceAll(RegExp('[^0-9]'), '');
    if (digits.length > maxDigits) digits = digits.substring(0, maxDigits);
    if (digits.isEmpty) return TextEditingValue.empty;
    final text = _format.format(int.parse(digits));
    return TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
  }
}
