import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:flutter/material.dart';

enum EtmamPillVariant {
  /// بنفسجي بتدرّج (متابعة، إنشاء الحساب).
  primary,

  /// برتقالي (إنشاء حساب بالواجهة الافتتاحية).
  secondary,

  /// أبيض ونص غامق (تسجيل الدخول بالواجهة).
  white,

  /// أبيض ونص بنفسجي ودائرة برتقالية (ابدأ الآن).
  whiteAccent,
}

/// زر «الكبسولة» من فيجما: نص على اليمين ودائرة فيها سهم على اليسار.
/// [large] = 58 (أزرار الصفحات)، والعادي 52 (الواجهة الافتتاحية).
class EtmamPillButton extends StatelessWidget {
  const EtmamPillButton({
    required this.label,
    required this.onPressed,
    super.key,
    this.variant = EtmamPillVariant.primary,
    this.large = true,
    this.isLoading = false,
    this.iconAsset = AppIcons.arrowNext,
    this.labelStyle,
  });

  /// بعض شاشات فيجما نص زرها مختلف (مثلاً «متابعة» 15.5 Bold بنوع الحساب).
  final TextStyle? labelStyle;

  /// الأيقونة جوا الدائرة (سهم افتراضياً، وصح بأزرار «تأكيد القطاع»).
  final String iconAsset;
  final String label;
  final VoidCallback? onPressed;
  final EtmamPillVariant variant;
  final bool large;
  final bool isLoading;

  bool get _enabled => onPressed != null && !isLoading;

  @override
  Widget build(BuildContext context) {
    final height = large ? 58.0 : 52.0;
    final circle = large ? 42.0 : 36.0;
    final style = _PillStyle.of(variant);

    final decoration = _enabled
        ? BoxDecoration(
            color: style.background,
            gradient: style.gradient,
            borderRadius: BorderRadius.circular(height / 2),
            boxShadow: style.shadow,
          )
        : BoxDecoration(
            color: AppColors.surfaceSunken,
            borderRadius: BorderRadius.circular(height / 2),
          );
    final foreground = _enabled ? style.foreground : AppColors.textTertiary;

    return Semantics(
      button: true,
      enabled: _enabled,
      label: label,
      child: DecoratedBox(
        decoration: decoration,
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            onTap: _enabled ? onPressed : null,
            borderRadius: BorderRadius.circular(height / 2),
            child: SizedBox(
              height: height,
              child: Padding(
                // فيجما: النص 24 من البداية بالكبير و18 بالعادي، والدائرة 8 من النهاية
                padding: EdgeInsetsDirectional.only(start: large ? 24 : 18, end: 8),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        label,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        // فيجما: 15 Regular للكبير و13 Regular للعادي
                        style: (labelStyle ?? (large ? AppTextStyles.button : AppTextStyles.bodySm)).copyWith(color: foreground),
                      ),
                    ),
                    Container(
                      width: circle,
                      height: circle,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: _enabled ? style.circle : AppColors.white.withValues(alpha: 0.6),
                        shape: BoxShape.circle,
                      ),
                      child: isLoading
                          ? SizedBox.square(
                              dimension: 18,
                              child: CircularProgressIndicator(strokeWidth: 2, color: style.arrow),
                            )
                          : AppIcon(
                              iconAsset,
                              size: 18,
                              color: _enabled ? style.arrow : AppColors.textTertiary,
                            ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _PillStyle {
  const _PillStyle({
    required this.foreground,
    required this.circle,
    required this.arrow,
    this.background,
    this.gradient,
    this.shadow,
  });

  factory _PillStyle.of(EtmamPillVariant variant) => switch (variant) {
    EtmamPillVariant.primary => _PillStyle(
      gradient: AppColors.primaryGradient,
      foreground: AppColors.white,
      circle: AppColors.white.withValues(alpha: 0.18),
      arrow: AppColors.white,
      shadow: [
        BoxShadow(color: AppColors.primary.withValues(alpha: 0.30), blurRadius: 24, offset: const Offset(0, 12)),
      ],
    ),
    EtmamPillVariant.secondary => _PillStyle(
      background: AppColors.secondary,
      foreground: AppColors.white,
      circle: AppColors.white.withValues(alpha: 0.25),
      arrow: AppColors.white,
      shadow: [
        BoxShadow(color: AppColors.secondary.withValues(alpha: 0.35), blurRadius: 20, offset: const Offset(0, 8)),
      ],
    ),
    EtmamPillVariant.white => const _PillStyle(
      background: AppColors.white,
      foreground: AppColors.textPrimary,
      circle: AppColors.surfaceSoft,
      arrow: AppColors.textPrimary,
    ),
    EtmamPillVariant.whiteAccent => const _PillStyle(
      background: AppColors.white,
      foreground: AppColors.primary,
      circle: AppColors.secondary,
      arrow: AppColors.white,
    ),
  };

  final Color? background;
  final Gradient? gradient;
  final Color foreground;
  final Color circle;
  final Color arrow;
  final List<BoxShadow>? shadow;
}
