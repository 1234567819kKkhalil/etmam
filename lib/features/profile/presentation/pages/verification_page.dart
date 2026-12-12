import 'dart:async';

import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/di/injection.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/router/app_routes.dart';
import 'package:etmam/core/session/session_manager.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:etmam/core/widgets/etmam_fade_up_in.dart';
import 'package:etmam/features/auth/presentation/account_type_ui.dart';
import 'package:etmam/features/profile/domain/entities/account.dart';
import 'package:etmam/features/profile/presentation/cubit/support_cubits.dart';
import 'package:etmam/features/profile/presentation/widgets/settings_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

/// ST05 · توثيق الحساب: التقدّم والخطوات (الجوال، بيانات الحساب، الهوية، السيلفي).
/// «بيانات الحساب» هي اللي كانت بإنشاء الحساب: للفرد الاسم والدولة والمدينة،
/// وللحساب التجاري خطوات الشركة والسجل التجاري.
class VerificationPage extends StatelessWidget {
  const VerificationPage({required this.initial, super.key});

  /// اللي كان بحسابي لحد ما توصل الحالة من السيرفر.
  final AccountVerification initial;

  Future<void> _open(BuildContext context, String route) async {
    final cubit = context.read<LoadCubit<AccountVerification>>();
    await context.push<void>(route);
    if (!cubit.isClosed) unawaited(cubit.load());
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocBuilder<LoadCubit<AccountVerification>, LoadState<AccountVerification>>(
      builder: (context, state) {
        final verification = state.data ?? initial;
        final identityStarted = verification.identity != VerificationState.none;
        final business = getIt<SessionManager>().businessAccount;
        return SettingsScaffold(
          title: l10n.accountVerification,
          children: [
            EtmamFadeUpIn(child: _Hero(verification: verification)),
            const SizedBox(height: 14),
            SettingsCard(
              children: [
                _StepTile(
                  icon: AppIcons.smartphone,
                  title: l10n.stepPhoneTitle,
                  body: l10n.stepDone,
                  state: verification.phone,
                ),
                const SizedBox(height: 10),
                _StepTile(
                  icon: business == null ? AppIcons.user : AppIcons.building,
                  title: l10n.stepProfileTitle,
                  body: business == null ? l10n.stepProfileBody : l10n.stepBusinessProfileBody,
                  state: verification.profile,
                  onStart: () => unawaited(
                    _open(
                      context,
                      business == null
                          ? AppRoutes.verificationProfile
                          : AppRoutes.verificationBusinessFor(business.apiValue),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                _StepTile(
                  icon: AppIcons.idCard,
                  title: l10n.stepIdentityTitle,
                  body: l10n.stepIdentityBody,
                  state: verification.identity,
                  onStart: () => unawaited(_open(context, AppRoutes.identityUpload)),
                ),
                const SizedBox(height: 10),
                _StepTile(
                  icon: AppIcons.camera,
                  title: l10n.stepSelfieTitle,
                  body: l10n.stepSelfieBody,
                  state: verification.selfie,
                  // السيلفي بيتقارن مع صورة الهوية، فبنبلّش فيها أول
                  onStart: () => unawaited(_open(context, identityStarted ? AppRoutes.selfie : AppRoutes.identityUpload)),
                ),
              ],
            ),
          ],
        );
      },
    );
  }
}

class _Hero extends StatelessWidget {
  const _Hero({required this.verification});

  final AccountVerification verification;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final total = verification.steps.length;
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 22, 20, 20),
      decoration: BoxDecoration(
        gradient: AppColors.primaryGradient,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(color: AppColors.primary.withValues(alpha: 0.3), blurRadius: 24, offset: const Offset(0, 10)),
        ],
      ),
      child: Column(
        children: [
          Container(
            width: 64,
            height: 64,
            alignment: Alignment.center,
            decoration: BoxDecoration(color: AppColors.white.withValues(alpha: 0.16), shape: BoxShape.circle),
            child: const AppIcon(AppIcons.shield, size: 30, color: AppColors.white),
          ),
          const SizedBox(height: 14),
          Text(
            l10n.verifyHeroTitle,
            textAlign: TextAlign.center,
            style: AppTextStyles.title.copyWith(fontSize: 17, color: AppColors.white, height: 1.3),
          ),
          const SizedBox(height: 6),
          Text(
            l10n.verifyHeroBody,
            textAlign: TextAlign.center,
            style: AppTextStyles.caption.copyWith(color: AppColors.white.withValues(alpha: 0.85), height: 1.4),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Text(
                l10n.verifyProgress(verification.doneCount, total),
                style: AppTextStyles.tiny.copyWith(fontWeight: FontWeight.w800, color: AppColors.white),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(999),
                  child: TweenAnimationBuilder<double>(
                    tween: Tween(end: verification.doneCount / total),
                    duration: const Duration(milliseconds: 500),
                    curve: Curves.easeOutCubic,
                    builder: (context, value, _) => LinearProgressIndicator(
                      value: value,
                      minHeight: 6,
                      backgroundColor: AppColors.white.withValues(alpha: 0.2),
                      valueColor: const AlwaysStoppedAnimation(AppColors.white),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// خطوة: دائرة أيقونة بيضاء 40، العنوان والوصف، وبالآخر ✓ أو «قيد المراجعة» أو «ابدأ».
class _StepTile extends StatelessWidget {
  const _StepTile({required this.icon, required this.title, required this.body, required this.state, this.onStart});

  final String icon;
  final String title;
  final String body;
  final VerificationState state;
  final VoidCallback? onStart;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final done = state == VerificationState.verified;
    final pending = state == VerificationState.pending;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
      decoration: BoxDecoration(
        color: done ? AppColors.lilac : AppColors.surfaceSoft,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            alignment: Alignment.center,
            decoration: const BoxDecoration(color: AppColors.white, shape: BoxShape.circle),
            child: AppIcon(icon, size: 18, color: AppColors.primary),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppTextStyles.bodyMd.copyWith(fontWeight: FontWeight.w700, color: AppColors.ink)),
                const SizedBox(height: 2),
                Text(
                  pending ? l10n.verificationPending : body,
                  style: AppTextStyles.tinyMedium.copyWith(
                    color: done ? AppColors.primary : (pending ? AppColors.secondary : AppColors.textMuted),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          if (done)
            Container(
              width: 26,
              height: 26,
              alignment: Alignment.center,
              decoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
              child: const AppIcon(AppIcons.check, size: 13, color: AppColors.white),
            )
          else if (pending)
            const AppIcon(AppIcons.clock, size: 20, color: AppColors.secondary)
          else
            Material(
              borderRadius: BorderRadius.circular(999),
              color: AppColors.primary,
              child: InkWell(
                onTap: onStart,
                borderRadius: BorderRadius.circular(999),
                child: Ink(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
                  decoration: BoxDecoration(gradient: AppColors.bubbleGradient, borderRadius: BorderRadius.circular(999)),
                  child: Text(
                    l10n.startAction,
                    style: AppTextStyles.caption.copyWith(fontWeight: FontWeight.w700, color: AppColors.white),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
