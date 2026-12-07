import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/utils/currency_formatter.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:etmam/features/projects/domain/entities/project_details.dart';
import 'package:flutter/material.dart';

/// SB04 · «شكراً لإضافة سومك!». بترجع true إذا اختار «متابعة السوم».
Future<bool?> showBidSuccessDialog(BuildContext context, {required ProjectDetails project, required num amount}) {
  return showGeneralDialog<bool>(
    context: context,
    barrierDismissible: true,
    barrierLabel: MaterialLocalizations.of(context).modalBarrierDismissLabel,
    barrierColor: AppColors.shade.withValues(alpha: 0.55),
    transitionDuration: const Duration(milliseconds: 320),
    pageBuilder: (_, _, _) => _BidSuccessDialog(project: project, amount: amount),
    transitionsBuilder: (_, animation, _, child) {
      final curved = CurvedAnimation(parent: animation, curve: Curves.easeOutBack, reverseCurve: Curves.easeIn);
      return FadeTransition(
        opacity: CurvedAnimation(parent: animation, curve: Curves.easeOut),
        child: ScaleTransition(scale: Tween<double>(begin: 0.88, end: 1).animate(curved), child: child),
      );
    },
  );
}

class _BidSuccessDialog extends StatelessWidget {
  const _BidSuccessDialog({required this.project, required this.amount});

  final ProjectDetails project;
  final num amount;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final muted = AppTextStyles.captionMedium.copyWith(color: AppColors.textMuted, height: 1.2);

    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 28),
        child: Material(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(28),
          elevation: 0,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 28),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(28),
              boxShadow: [
                BoxShadow(color: AppColors.shade.withValues(alpha: 0.25), blurRadius: 40, offset: const Offset(0, 16)),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // الصح بينطّ بعد ما تفتح النافذة
                Center(
                  child: TweenAnimationBuilder<double>(
                    tween: Tween(begin: 0, end: 1),
                    duration: const Duration(milliseconds: 650),
                    curve: const Interval(0.25, 1, curve: Curves.elasticOut),
                    builder: (context, value, child) => Transform.scale(scale: value, child: child),
                    child: Container(
                      width: 84,
                      height: 84,
                      alignment: Alignment.center,
                      decoration: const BoxDecoration(color: AppColors.lilac, shape: BoxShape.circle),
                      child: Container(
                        width: 60,
                        height: 60,
                        alignment: Alignment.center,
                        decoration: const BoxDecoration(color: AppColors.primaryVivid, shape: BoxShape.circle),
                        child: const AppIcon(AppIcons.check, size: 30, color: AppColors.white),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  l10n.bidThanksTitle,
                  textAlign: TextAlign.center,
                  style: AppTextStyles.h1.copyWith(color: AppColors.ink, height: 1.2),
                ),
                const SizedBox(height: 14),
                Text(
                  l10n.bidThanksBody,
                  textAlign: TextAlign.center,
                  style: AppTextStyles.bodyMd.copyWith(color: AppColors.textMuted, height: 22 / 14),
                ),
                const SizedBox(height: 14),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  decoration: BoxDecoration(color: AppColors.lavender, borderRadius: BorderRadius.circular(16)),
                  child: Column(
                    children: [
                      Text(l10n.yourBid, style: muted),
                      const SizedBox(height: 4),
                      Text(
                        CurrencyFormatter.format(amount, project.country),
                        style: AppTextStyles.h2.copyWith(fontSize: 24, color: AppColors.primary, height: 1.2),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${project.title} · #${project.number}',
                        textAlign: TextAlign.center,
                        style: muted,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                SizedBox(
                  height: 49,
                  child: FilledButton(
                    onPressed: () => Navigator.of(context).pop(false),
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      shape: const StadiumBorder(),
                      textStyle: AppTextStyles.title,
                    ),
                    child: Text(l10n.done),
                  ),
                ),
                const SizedBox(height: 14),
                SizedBox(
                  height: 48,
                  child: OutlinedButton(
                    onPressed: () => Navigator.of(context).pop(true),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.primary,
                      side: const BorderSide(color: AppColors.borderSubtle, width: 1.2),
                      shape: const StadiumBorder(),
                      textStyle: AppTextStyles.bodyLg.copyWith(fontWeight: FontWeight.w700),
                    ),
                    child: Text(l10n.followAuction),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
