import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:flutter/material.dart';

/// ديالوج النتيجة من فيجما («شكراً على تقييمك!» SP04، «وصل بلاغك للإدارة» SP07):
/// دائرة 84 فاتحة جواها دائرة 60 بنفسجية بأيقونة، عنوان 22، وصف 14، زر كامل العرض،
/// ورابط اختياري تحته. [extra] تحت العنوان و[belowBody] تحت الوصف. العرض 334 (28 من كل جنب) وبيدخل بتكبير ناعم.
Future<T?> showEtmamResultDialog<T>(
  BuildContext context, {
  required String icon,
  required String title,
  required String body,
  required String actionLabel,
  Widget? extra,
  Widget? belowBody,
  String? linkLabel,
  VoidCallback? onLink,
  double iconSize = 30,
}) {
  return showGeneralDialog<T>(
    context: context,
    barrierDismissible: true,
    barrierLabel: MaterialLocalizations.of(context).modalBarrierDismissLabel,
    barrierColor: AppColors.shade.withValues(alpha: 0.55),
    transitionDuration: const Duration(milliseconds: 260),
    pageBuilder: (context, _, _) => _ResultDialog(
      icon: icon,
      iconSize: iconSize,
      title: title,
      body: body,
      actionLabel: actionLabel,
      extra: extra,
      belowBody: belowBody,
      linkLabel: linkLabel,
      onLink: onLink,
    ),
    transitionBuilder: (context, animation, _, child) {
      final curve = CurvedAnimation(parent: animation, curve: Curves.easeOutBack, reverseCurve: Curves.easeIn);
      return FadeTransition(
        opacity: animation,
        child: ScaleTransition(scale: Tween<double>(begin: 0.9, end: 1).animate(curve), child: child),
      );
    },
  );
}

class _ResultDialog extends StatelessWidget {
  const _ResultDialog({
    required this.icon,
    required this.iconSize,
    required this.title,
    required this.body,
    required this.actionLabel,
    this.extra,
    this.belowBody,
    this.linkLabel,
    this.onLink,
  });

  final String icon;
  final double iconSize;
  final String title;
  final String body;
  final String actionLabel;

  /// تحت العنوان (مثلاً نجوم التقييم بـ SP04).
  final Widget? extra;

  /// تحت الوصف (مثلاً رقم البلاغ بـ SP07).
  final Widget? belowBody;
  final String? linkLabel;
  final VoidCallback? onLink;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 28),
        child: Material(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(28),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 28),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 84,
                  height: 84,
                  alignment: Alignment.center,
                  decoration: const BoxDecoration(color: AppColors.lilac, shape: BoxShape.circle),
                  child: Container(
                    width: 60,
                    height: 60,
                    alignment: Alignment.center,
                    decoration: const BoxDecoration(color: AppColors.verifiedBadge, shape: BoxShape.circle),
                    child: AppIcon(icon, size: iconSize, color: AppColors.white),
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: AppTextStyles.h1.copyWith(color: AppColors.ink, height: 1.2),
                ),
                if (extra != null) ...[const SizedBox(height: 14), extra!],
                const SizedBox(height: 14),
                Text(
                  body,
                  textAlign: TextAlign.center,
                  style: AppTextStyles.bodyMd.copyWith(color: AppColors.textMuted, height: 22 / 14),
                ),
                if (belowBody != null) ...[const SizedBox(height: 14), belowBody!],
                const SizedBox(height: 14),
                SizedBox(
                  width: double.infinity,
                  child: Material(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(999),
                    child: InkWell(
                      onTap: () => Navigator.of(context).pop(),
                      borderRadius: BorderRadius.circular(999),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        child: Text(
                          actionLabel,
                          textAlign: TextAlign.center,
                          style: AppTextStyles.title.copyWith(color: AppColors.white),
                        ),
                      ),
                    ),
                  ),
                ),
                if (linkLabel != null) ...[
                  const SizedBox(height: 14),
                  GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () {
                      Navigator.of(context).pop();
                      onLink?.call();
                    },
                    child: Text(
                      linkLabel!,
                      style: AppTextStyles.bodyMd.copyWith(fontWeight: FontWeight.w700, color: AppColors.primary),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
