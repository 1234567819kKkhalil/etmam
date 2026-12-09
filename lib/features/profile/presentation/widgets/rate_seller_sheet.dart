import 'dart:async';

import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/l10n/generated/app_localizations.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:etmam/core/widgets/etmam_action_sheet.dart';
import 'package:etmam/features/profile/domain/entities/seller_feedback.dart';
import 'package:etmam/features/profile/domain/entities/seller_profile.dart';
import 'package:etmam/features/profile/presentation/cubit/seller_feedback_cubits.dart';
import 'package:etmam/features/profile/presentation/seller_ui.dart';
import 'package:etmam/features/profile/presentation/widgets/seller_common.dart';
import 'package:etmam/features/profile/presentation/widgets/sheet_text_area.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// SP03 · شيت «قيّم البائع»: النجوم، الوسوم، التعليق، والإرسال.
/// بيرجع النجوم اللي انبعتت (للديالوج SP04)، أو null إذا سكّر بدون إرسال.
class RateSellerSheet extends StatelessWidget {
  const RateSellerSheet({required this.profile, super.key});

  final SellerProfile profile;

  Future<void> _submit(BuildContext context) async {
    final cubit = context.read<RateSellerCubit>();
    final sent = await cubit.submit();
    if (!context.mounted) return;
    if (sent) {
      Navigator.of(context).pop(cubit.state.stars);
    } else {
      context.showSnack(cubit.state.errorMessage ?? context.l10n.genericError, isError: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final deal = profile.rateableDeal;

    return BlocBuilder<RateSellerCubit, RateSellerState>(
      builder: (context, state) {
        final cubit = context.read<RateSellerCubit>();
        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            EtmamSheetHeader(title: l10n.rateSellerTitle),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(color: AppColors.lavender, borderRadius: BorderRadius.circular(16)),
              child: Row(
                children: [
                  SellerAvatar(url: profile.avatarUrl, size: 40),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          profile.name,
                          style: AppTextStyles.bodyMd.copyWith(fontWeight: FontWeight.w700, color: AppColors.ink),
                        ),
                        if (deal != null) ...[
                          const SizedBox(height: 2),
                          Text(
                            l10n.aboutDeal(deal.title, '${deal.number}'),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: SellerText.mutedSmall,
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Text(
              l10n.howWasDealing,
              textAlign: TextAlign.center,
              style: AppTextStyles.title.copyWith(fontSize: 15, color: AppColors.ink),
            ),
            const SizedBox(height: 16),
            _StarPicker(value: state.stars, onChanged: cubit.setStars),
            const SizedBox(height: 16),
            Center(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 200),
                child: Container(
                  key: ValueKey(state.stars),
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
                  decoration: BoxDecoration(color: AppColors.ratingSoft, borderRadius: BorderRadius.circular(999)),
                  child: Text(
                    state.stars == 0 ? l10n.pickStars : l10n.ratingLabel(_ratingWord(l10n, state.stars), state.stars),
                    style: AppTextStyles.labelMd.copyWith(fontWeight: FontWeight.w700, color: AppColors.ratingInk),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              l10n.whatDidYouLike,
              style: AppTextStyles.labelMd.copyWith(fontWeight: FontWeight.w700, color: AppColors.ink),
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final tag in RatingTag.values)
                  _TagChip(
                    label: tag.label(l10n),
                    selected: state.tags.contains(tag),
                    onTap: () {
                      unawaited(HapticFeedback.selectionClick());
                      cubit.toggleTag(tag);
                    },
                  ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              l10n.writeComment,
              style: AppTextStyles.labelMd.copyWith(fontWeight: FontWeight.w700, color: AppColors.ink),
            ),
            const SizedBox(height: 16),
            SheetTextArea(
              hint: l10n.commentHint,
              maxLength: RateSellerState.maxComment,
              onChanged: cubit.setComment,
              fontSize: 13.5,
              lineHeight: 22,
              radius: 16,
              padding: const EdgeInsets.all(14),
            ),
            const SizedBox(height: 16),
            EtmamSheetPillButton(
              label: l10n.sendRating,
              isLoading: state.status == SubmitStatus.submitting,
              onPressed: state.canSubmit ? () => _submit(context) : null,
            ),
            const SizedBox(height: 16),
            Text(l10n.ratingPublicNote, textAlign: TextAlign.center, style: SellerText.mutedSmall),
          ],
        );
      },
    );
  }
}

/// خمس نجوم 40 بمسافة 10، بتتعبّى من اليمين وبتنبض لما تنضغط.
class _StarPicker extends StatelessWidget {
  const _StarPicker({required this.value, required this.onChanged});

  final int value;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        for (var star = 1; star <= 5; star++) ...[
          if (star > 1) const SizedBox(width: 10),
          Semantics(
            button: true,
            selected: star <= value,
            label: _ratingWord(context.l10n, star),
            child: GestureDetector(
              onTap: () {
                unawaited(HapticFeedback.lightImpact());
                onChanged(star);
              },
              child: TweenAnimationBuilder<double>(
                key: ValueKey('star-$star-${star <= value}'),
                tween: Tween(begin: star <= value ? 0.7 : 1, end: 1),
                duration: const Duration(milliseconds: 260),
                curve: Curves.easeOutBack,
                builder: (context, scale, child) => Transform.scale(scale: scale, child: child),
                child: AppIcon(
                  AppIcons.starFilled,
                  size: 40,
                  color: star <= value ? AppColors.star : AppColors.starEmpty,
                ),
              ),
            ),
          ),
        ],
      ],
    );
  }
}

class _TagChip extends StatelessWidget {
  const _TagChip({required this.label, required this.selected, required this.onTap});

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: selected ? AppColors.lavender : AppColors.white,
            borderRadius: BorderRadius.circular(999),
            border: Border.all(color: selected ? AppColors.primary : AppColors.borderInput, width: selected ? 1.4 : 1),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (selected) ...[
                const AppIcon(AppIcons.check, size: 12, color: AppColors.primary),
                const SizedBox(width: 4),
              ],
              Text(
                label,
                style: AppTextStyles.caption.copyWith(
                  fontSize: 12.5,
                  fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                  color: selected ? AppColors.primary : AppColors.textMuted,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// وصف عدد النجوم: «سيء» لـ 1 ... «ممتاز» لـ 5.
String _ratingWord(AppLocalizations l10n, int stars) => switch (stars) {
  <= 1 => l10n.ratingWord1,
  2 => l10n.ratingWord2,
  3 => l10n.ratingWord3,
  4 => l10n.ratingWord4,
  _ => l10n.ratingWord5,
};
