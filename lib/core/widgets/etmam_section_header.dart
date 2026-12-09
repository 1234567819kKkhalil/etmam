import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

/// عنوان قسم بالفورم مع رقم الخطوة بدائرة برتقالية.
class EtmamSectionHeader extends StatelessWidget {
  const EtmamSectionHeader({required this.number, required this.title, super.key, this.subtitle});

  final int number;
  final String title;
  final String? subtitle;

  static const LinearGradient _numberGradient = LinearGradient(
    colors: [Color(0xFFFF9E52), AppColors.secondary],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 22,
              height: 22,
              alignment: Alignment.center,
              decoration: const BoxDecoration(gradient: _numberGradient, shape: BoxShape.circle),
              child: Text(
                '$number',
                style: AppTextStyles.tiny.copyWith(color: AppColors.white, fontWeight: FontWeight.w700, height: 1),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(child: Text(title, style: AppTextStyles.cardTitle)),
          ],
        ),
        if (subtitle != null) ...[
          const SizedBox(height: 4),
          Text(
            subtitle!,
            style: AppTextStyles.captionMedium.copyWith(fontSize: 11.5, color: AppColors.textTertiary),
          ),
        ],
      ],
    );
  }
}
