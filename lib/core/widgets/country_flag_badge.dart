import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

/// علم الدولة بدائرة (مثل كروت مشاريع البيع والتقبيل).
class CountryFlagBadge extends StatelessWidget {
  const CountryFlagBadge({required this.country, super.key, this.size = 24});

  final Country country;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColors.white,
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.border),
      ),
      child: Text(country.flag, style: TextStyle(fontSize: size * 0.6)),
    );
  }
}
