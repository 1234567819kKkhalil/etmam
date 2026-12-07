import 'dart:async';

import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:etmam/core/widgets/etmam_action_sheet.dart';
import 'package:etmam/features/profile/domain/entities/seller_feedback.dart';
import 'package:etmam/features/profile/presentation/cubit/seller_feedback_cubits.dart';
import 'package:etmam/features/profile/presentation/seller_ui.dart';
import 'package:etmam/features/profile/presentation/widgets/seller_common.dart';
import 'package:etmam/features/profile/presentation/widgets/sheet_text_area.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// SP06 · شيت «الإبلاغ عن البائع»: الأسباب، التفاصيل، والإرسال.
/// بيرجع رقم البلاغ (للديالوج SP07)، أو null إذا سكّر بدون إرسال.
class ReportSellerSheet extends StatelessWidget {
  const ReportSellerSheet({required this.sellerName, super.key, this.title});

  final String sellerName;

  /// العنوان (الافتراضي «الإبلاغ عن البائع»، ومن الشات «الإبلاغ عن المستخدم» CH12).
  final String? title;

  Future<void> _submit(BuildContext context) async {
    final cubit = context.read<ReportSellerCubit>();
    final reference = await cubit.submit();
    if (!context.mounted) return;
    if (reference != null) {
      Navigator.of(context).pop(reference);
    } else {
      context.showSnack(cubit.state.errorMessage ?? context.l10n.genericError, isError: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocBuilder<ReportSellerCubit, ReportSellerState>(
      builder: (context, state) {
        final cubit = context.read<ReportSellerCubit>();
        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            EtmamSheetHeader(
              title: title ?? l10n.reportSeller,
              leading: Container(
                width: 32,
                height: 32,
                alignment: Alignment.center,
                decoration: const BoxDecoration(color: AppColors.expiredSoft, shape: BoxShape.circle),
                child: const AppIcon(AppIcons.flag, size: 18, color: AppColors.expired),
              ),
            ),
            const SizedBox(height: 14),
            Text(l10n.reportChooseReason(sellerName), style: SellerText.muted.copyWith(fontSize: 13)),
            const SizedBox(height: 14),
            for (final (index, reason) in ReportReason.values.indexed) ...[
              if (index > 0) const SizedBox(height: 8),
              _ReasonTile(
                label: reason.label(l10n),
                selected: state.reason == reason,
                onTap: () {
                  unawaited(HapticFeedback.selectionClick());
                  cubit.selectReason(reason);
                },
              ),
            ],
            const SizedBox(height: 14),
            Text(
              l10n.reportDetailsLabel,
              style: AppTextStyles.labelMd.copyWith(fontWeight: FontWeight.w700, color: AppColors.ink),
            ),
            const SizedBox(height: 14),
            SheetTextArea(
              hint: l10n.reportDetailsHint,
              maxLength: ReportSellerState.maxDetails,
              onChanged: cubit.setDetails,
            ),
            const SizedBox(height: 14),
            EtmamSheetPillButton(
              label: l10n.sendReport,
              color: AppColors.expired,
              isLoading: state.status == SubmitStatus.submitting,
              onPressed: state.canSubmit ? () => _submit(context) : null,
            ),
            const SizedBox(height: 14),
            Text(l10n.reportPrivacyNote, textAlign: TextAlign.center, style: SellerText.mutedSmall),
          ],
        );
      },
    );
  }
}

/// سبب بلاغ: رمادي فاتح، والمختار برتقالي بإطار ودائرة صح.
class _ReasonTile extends StatelessWidget {
  const _ReasonTile({required this.label, required this.selected, required this.onTap});

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      inMutuallyExclusiveGroup: true,
      checked: selected,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
          decoration: BoxDecoration(
            color: selected ? AppColors.expiredSoft : AppColors.surfaceSoft,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: selected ? AppColors.expired : AppColors.surfaceSoft, width: selected ? 1.5 : 1),
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  label,
                  style: AppTextStyles.bodyMd.copyWith(
                    fontSize: 13.5,
                    fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                    color: selected ? AppColors.expired : AppColors.ink,
                  ),
                ),
              ),
              AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                width: 20,
                height: 20,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: selected ? AppColors.expired : AppColors.white,
                  shape: BoxShape.circle,
                  border: Border.all(color: selected ? AppColors.expired : AppColors.borderInput, width: 1.5),
                ),
                child: selected ? const AppIcon(AppIcons.check, size: 12, color: AppColors.white) : null,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
