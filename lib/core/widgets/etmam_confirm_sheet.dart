import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:etmam/core/widgets/etmam_action_sheet.dart';
import 'package:flutter/material.dart';

/// لون زر التأكيد بشيت التأكيد.
enum EtmamConfirmTone {
  /// بنفسجي متدرّج (قبول سوم).
  primary,

  /// برتقالي غامق (إنهاء، حذف، إلغاء متابعة).
  danger,
}

/// شيت التأكيد من فيجما (DL02C-1 قبول السوم، DL02C-5 إنهاء السوم، حذف إعلان):
/// دائرة أيقونة 64، عنوان 19، [extra] اختياري (مثل مربع المبلغ)، وصف 13.5،
/// زر كبسولة بدائرة السهم، وتحته زر رمادي. بيرجع true إذا أكّد.
Future<bool> showEtmamConfirmSheet(
  BuildContext context, {
  required String icon,
  required String title,
  required String body,
  required String confirmLabel,
  required String cancelLabel,
  EtmamConfirmTone tone = EtmamConfirmTone.danger,
  Widget? extra,
}) async {
  final confirmed = await showEtmamActionSheet<bool>(
    context,
    builder: (_) => EtmamConfirmSheet(
      icon: icon,
      title: title,
      body: body,
      confirmLabel: confirmLabel,
      cancelLabel: cancelLabel,
      tone: tone,
      extra: extra,
    ),
  );
  return confirmed ?? false;
}

class EtmamConfirmSheet extends StatelessWidget {
  const EtmamConfirmSheet({
    required this.icon,
    required this.title,
    required this.body,
    required this.confirmLabel,
    required this.cancelLabel,
    super.key,
    this.tone = EtmamConfirmTone.danger,
    this.extra,
  });

  final String icon;
  final String title;
  final String body;
  final String confirmLabel;
  final String cancelLabel;
  final EtmamConfirmTone tone;
  final Widget? extra;

  @override
  Widget build(BuildContext context) {
    final danger = tone == EtmamConfirmTone.danger;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: 20),
        Center(
          child: Container(
            width: 64,
            height: 64,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: danger ? AppColors.expiredSoft : AppColors.lavender,
              shape: BoxShape.circle,
            ),
            child: AppIcon(icon, size: 28, color: danger ? AppColors.expired : AppColors.primary),
          ),
        ),
        const SizedBox(height: 14),
        Text(
          title,
          textAlign: TextAlign.center,
          style: AppTextStyles.title.copyWith(fontSize: 19, color: AppColors.ink, height: 1.2),
        ),
        if (extra != null) ...[const SizedBox(height: 14), extra!],
        const SizedBox(height: 12),
        Text(
          body,
          textAlign: TextAlign.center,
          style: AppTextStyles.bodySm.copyWith(fontSize: 13.5, height: 22 / 13.5, color: AppColors.textMuted),
        ),
        const SizedBox(height: 20),
        EtmamArrowPill(
          label: confirmLabel,
          color: danger ? AppColors.expired : null,
          onTap: () => Navigator.of(context).pop(true),
        ),
        const SizedBox(height: 12),
        Material(
          color: AppColors.surfaceSoft,
          borderRadius: BorderRadius.circular(18),
          child: InkWell(
            onTap: () => Navigator.of(context).pop(false),
            borderRadius: BorderRadius.circular(18),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 16),
              child: Text(
                cancelLabel,
                textAlign: TextAlign.center,
                style: AppTextStyles.title.copyWith(fontSize: 15, color: AppColors.ink, height: 1.2),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// الزر الكبير بفيجما: كبسولة 58 (بنفسجي متدرّج أو [color])، النص 15 بالبداية، ودائرة السهم 42 أبيض 18% بالنهاية.
class EtmamArrowPill extends StatelessWidget {
  const EtmamArrowPill({required this.label, required this.onTap, super.key, this.color, this.gradient});

  final String label;
  final VoidCallback? onTap;

  /// لون ثابت (برتقالي «زد سومك»، أحمر الإنهاء). null = التدرّج البنفسجي.
  final Color? color;
  final Gradient? gradient;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: color,
        gradient: color == null ? (gradient ?? AppColors.bubbleGradient) : null,
        borderRadius: BorderRadius.circular(29),
      ),
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(29),
          child: Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(24, 8, 8, 8),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.title.copyWith(fontSize: 15, color: AppColors.white, height: 1.2),
                  ),
                ),
                Container(
                  width: 42,
                  height: 42,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(color: AppColors.white.withValues(alpha: 0.18), shape: BoxShape.circle),
                  child: const AppIcon(AppIcons.arrowNext, size: 18, color: AppColors.white),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
