import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/utils/currency_formatter.dart';
import 'package:flutter/material.dart';

/// السعر بعملة الدولة. استعمله بكل الكروت بدل ما تكتب العملة يدوي.
class PriceText extends StatelessWidget {
  const PriceText({required this.amount, required this.country, super.key, this.style});

  final num amount;
  final Country country;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    return Text(
      CurrencyFormatter.format(amount, country),
      style: style ?? AppTextStyles.price,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
    );
  }
}
