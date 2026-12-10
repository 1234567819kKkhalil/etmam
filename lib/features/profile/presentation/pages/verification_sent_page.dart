import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:etmam/core/widgets/etmam_fade_up_in.dart';
import 'package:etmam/core/widgets/etmam_pill_button.dart';
import 'package:etmam/features/profile/domain/entities/account.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// ST05-3 · «طلبك وصل وقيد المراجعة».
class VerificationSentPage extends StatelessWidget {
  const VerificationSentPage({required this.verification, super.key});

  final AccountVerification verification;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: IconButton(
                  tooltip: MaterialLocalizations.of(context).backButtonTooltip,
                  onPressed: () => context.pop(),
                  icon: const AppIcon(AppIcons.arrowBack, size: 22, color: AppColors.textPrimary),
                ),
              ),
              const Spacer(),
              EtmamFadeUpIn(
                child: Container(
                  width: 132,
                  height: 132,
                  alignment: Alignment.center,
                  decoration: const BoxDecoration(color: AppColors.expiredSoft, shape: BoxShape.circle),
                  child: Container(
                    width: 98,
                    height: 98,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: AppColors.secondary,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.secondary.withValues(alpha: 0.35),
                          blurRadius: 24,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: const AppIcon(AppIcons.clock, size: 40, color: AppColors.white),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Text(
                l10n.verificationSentTitle,
                textAlign: TextAlign.center,
                style: AppTextStyles.h2.copyWith(fontSize: 21, color: AppColors.ink),
              ),
              const SizedBox(height: 10),
              Text(
                l10n.verificationSentBody,
                textAlign: TextAlign.center,
                style: AppTextStyles.bodySm.copyWith(color: AppColors.textMuted, height: 1.6),
              ),
              const SizedBox(height: 22),
              EtmamFadeUpIn(
                delay: const Duration(milliseconds: 80),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(color: AppColors.surfaceSoft, borderRadius: BorderRadius.circular(20)),
                  child: Column(
                    children: [
                      for (final (index, (title, state)) in [
                        (l10n.stepPhoneTitle, verification.phone),
                        (l10n.stepIdentityShort, verification.identity),
                        (l10n.stepSelfieTitle, verification.selfie),
                      ].indexed) ...[
                        if (index > 0) const SizedBox(height: 12),
                        _StatusRow(title: title, state: state),
                      ],
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 22),
              EtmamPillButton(label: l10n.backToAccount, onPressed: () => context.pop()),
              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatusRow extends StatelessWidget {
  const _StatusRow({required this.title, required this.state});

  final String title;
  final VerificationState state;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final done = state == VerificationState.verified;
    return Row(
      children: [
        Container(
          width: 26,
          height: 26,
          alignment: Alignment.center,
          decoration: BoxDecoration(color: done ? AppColors.primary : AppColors.secondary, shape: BoxShape.circle),
          child: AppIcon(done ? AppIcons.check : AppIcons.clock, size: 13, color: AppColors.white),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(title, style: AppTextStyles.bodyMd.copyWith(fontWeight: FontWeight.w700, color: AppColors.ink)),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
          decoration: BoxDecoration(
            color: done ? AppColors.lilac : AppColors.expiredSoft,
            borderRadius: BorderRadius.circular(999),
          ),
          child: Text(
            done ? l10n.verifiedShort : l10n.verificationPending,
            style: AppTextStyles.tiny.copyWith(
              fontWeight: FontWeight.w700,
              color: done ? AppColors.primary : AppColors.expired,
            ),
          ),
        ),
      ],
    );
  }
}
