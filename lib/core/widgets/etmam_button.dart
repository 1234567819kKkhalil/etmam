import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_sizes.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

enum EtmamButtonVariant { primary, secondary, white, outline, whatsapp }

/// الزر الموحّد بكل التطبيق.
class EtmamButton extends StatelessWidget {
  const EtmamButton({
    required this.label,
    required this.onPressed,
    super.key,
    this.variant = EtmamButtonVariant.primary,
    this.isLoading = false,
    this.icon,
  });

  final String label;
  final VoidCallback? onPressed;
  final EtmamButtonVariant variant;
  final bool isLoading;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final (Color bg, Color fg, BorderSide side) = switch (variant) {
      EtmamButtonVariant.primary => (AppColors.primary, AppColors.white, BorderSide.none),
      EtmamButtonVariant.secondary => (AppColors.secondary, AppColors.white, BorderSide.none),
      EtmamButtonVariant.white => (AppColors.white, AppColors.textPrimary, BorderSide.none),
      EtmamButtonVariant.outline => (Colors.transparent, AppColors.primary, const BorderSide(color: AppColors.primary)),
      EtmamButtonVariant.whatsapp => (AppColors.whatsapp, AppColors.white, BorderSide.none),
    };

    return SizedBox(
      height: AppSizes.buttonHeight,
      width: double.infinity,
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: bg,
          foregroundColor: fg,
          disabledBackgroundColor: bg.withValues(alpha: 0.6),
          disabledForegroundColor: fg,
          elevation: 0,
          side: side,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppSizes.radiusMd)),
        ),
        child: isLoading
            ? SizedBox.square(
                dimension: 22,
                child: CircularProgressIndicator(strokeWidth: 2.4, color: fg),
              )
            : Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (icon != null) ...[
                    Icon(icon, size: AppSizes.iconMd),
                    const SizedBox(width: AppSizes.xs),
                  ],
                  Flexible(
                    child: Text(
                      label,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.button.copyWith(color: fg),
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
