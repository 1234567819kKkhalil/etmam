import 'package:etmam/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// خط Tajawal بنفس أحجام فيجما.
/// ملاحظة: لاحقاً منحط ملفات الخط بـ assets/fonts بدل google_fonts عشان يشتغل أوفلاين.
abstract final class AppTextStyles {
  /// ارتفاع السطر «normal» بفيجما لخط Tajawal = 1.2 من حجم الخط (13 → 16، 15 → 18).
  /// [TextLeadingDistribution.even] بيوزّع المسافة فوق وتحت النص بالتساوي زي فيجما.
  static TextStyle get _base => GoogleFonts.tajawal(
    textStyle: const TextStyle(leadingDistribution: TextLeadingDistribution.even),
    color: AppColors.textPrimary,
    height: 1.2,
  );

  /// شعار «إتمام» الكبير بالسبلاش (40).
  static TextStyle get display => _base.copyWith(fontSize: 40, fontWeight: FontWeight.w700, height: 1.2);

  /// عناوين الشاشات (22، سطر 38).
  static TextStyle get h1 => _base.copyWith(fontSize: 22, fontWeight: FontWeight.w700, height: 38 / 22);
  static TextStyle get h2 => _base.copyWith(fontSize: 20, fontWeight: FontWeight.w700);
  static TextStyle get h3 => _base.copyWith(fontSize: 18, fontWeight: FontWeight.w700);
  static TextStyle get title => _base.copyWith(fontSize: 16, fontWeight: FontWeight.w700);

  /// عنوان الكرت (14.5 بولد).
  static TextStyle get cardTitle => _base.copyWith(fontSize: 14.5, fontWeight: FontWeight.w700);

  static TextStyle get bodyLg => _base.copyWith(fontSize: 15, fontWeight: FontWeight.w400);
  static TextStyle get bodyMd => _base.copyWith(fontSize: 14, fontWeight: FontWeight.w400);
  static TextStyle get bodySm => _base.copyWith(fontSize: 13, fontWeight: FontWeight.w400);
  static TextStyle get labelMd => _base.copyWith(fontSize: 13, fontWeight: FontWeight.w500);
  static TextStyle get caption =>
      _base.copyWith(fontSize: 12, fontWeight: FontWeight.w400, color: AppColors.textSecondary);
  static TextStyle get captionMedium => _base.copyWith(fontSize: 12, fontWeight: FontWeight.w500);
  static TextStyle get tiny => _base.copyWith(fontSize: 11, fontWeight: FontWeight.w400);
  static TextStyle get tinyMedium => _base.copyWith(fontSize: 11, fontWeight: FontWeight.w500, height: 16 / 11);

  /// نص أزرار الكبسولة بفيجما: 15 Regular.
  static TextStyle get button => _base.copyWith(fontSize: 15, fontWeight: FontWeight.w400);
  static TextStyle get price => _base.copyWith(fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.primary);
}
