import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:flutter/material.dart';

/// بانر صاحب الإعلان (DL03-6 ← DL03-13): زوايا 20، حشوة 16×14، شيب أبيض 18%، عنوان 15 وسطر 12.
class OwnerBanner extends StatelessWidget {
  const OwnerBanner({
    required this.title,
    required this.body,
    super.key,
    this.chip,
    this.color,
    this.gradient = AppColors.bubbleGradient,
    this.icon,
  });

  final String title;
  final String body;
  final String? chip;

  /// لون ثابت (الإيقاف المؤقت، المباع) بدل [gradient].
  final Color? color;
  final Gradient gradient;

  /// دائرة 44 بالبداية (ساعة المراجعة، صح المباع).
  final String? icon;

  @override
  Widget build(BuildContext context) {
    final chip = this.chip;
    final icon = this.icon;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: color,
        gradient: color == null ? gradient : null,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: (color ?? AppColors.primary).withValues(alpha: 0.25),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (icon != null) ...[
            Container(
              width: 44,
              height: 44,
              alignment: Alignment.center,
              decoration: BoxDecoration(color: AppColors.white.withValues(alpha: 0.18), shape: BoxShape.circle),
              child: AppIcon(icon, size: 22, color: AppColors.white),
            ),
            const SizedBox(width: 12),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (chip != null) ...[
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.white.withValues(alpha: 0.18),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      chip,
                      style: AppTextStyles.tiny.copyWith(
                        fontWeight: FontWeight.w700,
                        color: AppColors.white,
                        height: 1.3,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                ],
                Text(title, style: AppTextStyles.title.copyWith(fontSize: 15, color: AppColors.white, height: 1.3)),
                const SizedBox(height: 4),
                Text(body, style: AppTextStyles.caption.copyWith(color: AppColors.onBrandSoft, height: 1.5)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// كرت المفتاح: أبيض بحدود بنفسجية 25% وزوايا 18.
class OwnerToggleCard extends StatelessWidget {
  const OwnerToggleCard({
    required this.title,
    required this.body,
    required this.value,
    required this.onChanged,
    super.key,
  });

  final String title;
  final String body;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 12, 12),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.primary.withValues(alpha: 0.25)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTextStyles.bodyMd.copyWith(fontWeight: FontWeight.w700, color: AppColors.ink),
                ),
                const SizedBox(height: 3),
                Text(body, style: AppTextStyles.caption.copyWith(color: AppColors.textMuted, height: 1.4)),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Switch(
            value: value,
            onChanged: onChanged,
            activeTrackColor: AppColors.primary,
            inactiveTrackColor: AppColors.borderInput,
            trackOutlineColor: const WidgetStatePropertyAll(Colors.transparent),
          ),
        ],
      ),
    );
  }
}

/// زر بصف الأفعال (زوايا 14، 14 بولد): خلفية اللون 8% وحدود 35%.
typedef OwnerAction = ({String label, String icon, Color color, VoidCallback onTap});

class OwnerActionRow extends StatelessWidget {
  const OwnerActionRow({required this.actions, super.key});

  final List<OwnerAction> actions;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (final (index, action) in actions.indexed) ...[
          if (index > 0) const SizedBox(width: 8),
          Expanded(
            child: Material(
              color: action.color.withValues(alpha: 0.08),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
                side: BorderSide(color: action.color.withValues(alpha: 0.35)),
              ),
              child: InkWell(
                onTap: action.onTap,
                borderRadius: BorderRadius.circular(14),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 12),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      AppIcon(action.icon, size: 16, color: action.color),
                      const SizedBox(width: 6),
                      Flexible(
                        child: Text(
                          action.label,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyles.bodyMd.copyWith(
                            fontWeight: FontWeight.w700,
                            color: action.color,
                            height: 1.2,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ],
    );
  }
}

/// خطوات المراجعة (DL03-8): «تم الإرسال ← قيد المراجعة ← نشر الإعلان».
class OwnerReviewSteps extends StatelessWidget {
  const OwnerReviewSteps({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final steps = [(l10n.stepSubmitted, true), (l10n.stepReview, true), (l10n.stepPublished, false)];
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(18)),
      child: Row(
        children: [
          for (final (index, (label, done)) in steps.indexed) ...[
            if (index > 0)
              Expanded(
                child: Container(
                  height: 2,
                  margin: const EdgeInsets.only(bottom: 22),
                  color: done ? AppColors.secondary : AppColors.divider,
                ),
              ),
            Column(
              children: [
                Container(
                  width: 28,
                  height: 28,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: done ? AppColors.secondary : AppColors.surfaceSoft,
                    border: done ? null : Border.all(color: AppColors.divider, width: 1.5),
                  ),
                  child: done
                      ? AppIcon(index == 1 ? AppIcons.clock : AppIcons.check, size: 14, color: AppColors.white)
                      : Text(
                          '${index + 1}',
                          style: AppTextStyles.caption.copyWith(
                            fontWeight: FontWeight.w700,
                            color: AppColors.textMuted,
                          ),
                        ),
                ),
                const SizedBox(height: 6),
                Text(
                  label,
                  style: AppTextStyles.tiny.copyWith(
                    fontWeight: FontWeight.w700,
                    color: done ? AppColors.ink : AppColors.textMuted,
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

/// أسفل صفحة صاحب الإعلان: «مشاركة» بحدود (50، زوايا 16)، و[primary] اختياري جنبه.
class OwnerBottomBar extends StatelessWidget {
  const OwnerBottomBar({required this.onShare, super.key, this.primary});

  final VoidCallback onShare;
  final Widget? primary;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final share = SizedBox(
      height: 50,
      child: Material(
        color: AppColors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: AppColors.primary.withValues(alpha: 0.45), width: 1.5),
        ),
        child: InkWell(
          onTap: onShare,
          borderRadius: BorderRadius.circular(16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const AppIcon(AppIcons.share, size: 18, color: AppColors.primary),
              const SizedBox(width: 8),
              Text(
                l10n.share,
                style: AppTextStyles.bodyMd.copyWith(fontWeight: FontWeight.w700, color: AppColors.primary),
              ),
            ],
          ),
        ),
      ),
    );
    final primary = this.primary;
    return DecoratedBox(
      decoration: const BoxDecoration(
        color: AppColors.white,
        boxShadow: [BoxShadow(color: AppColors.softShadow, blurRadius: 20, offset: Offset(0, -4))],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
          child: primary == null
              ? share
              : Row(
                  children: [
                    Expanded(flex: 2, child: share),
                    const SizedBox(width: 10),
                    Expanded(flex: 3, child: primary),
                  ],
                ),
        ),
      ),
    );
  }
}
