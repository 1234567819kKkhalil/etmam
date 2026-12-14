import 'dart:async';

import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/router/app_routes.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_sizes.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/widgets/etmam_hero_header.dart';
import 'package:etmam/core/widgets/etmam_pill_button.dart';
import 'package:etmam/core/widgets/etmam_steps_bar.dart';
import 'package:etmam/features/auth/domain/entities/otp_challenge.dart';
import 'package:etmam/features/auth/presentation/otp/cubit/otp_cubit.dart';
import 'package:etmam/features/auth/presentation/otp/cubit/otp_state.dart';
import 'package:etmam/features/auth/presentation/otp/widgets/otp_input.dart';
import 'package:etmam/features/auth/presentation/otp/widgets/otp_resend_row.dart';
import 'package:etmam/features/auth/presentation/pages/account_ready_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

/// رمز التحقق لإنشاء حساب جديد أو لتسجيل الدخول (الاتنين برقم الجوال بس).
enum OtpPurpose { signUp, login }

/// اللي بتحتاجه شاشة رمز التحقق.
class OtpArgs {
  const OtpArgs({required this.challenge, required this.purpose, this.redirectTo});

  final OtpChallenge challenge;
  final OtpPurpose purpose;

  /// للدخول: الشاشة المحمية اللي حاول يفوتها قبل ما ينطلب منه يسجّل.
  final String? redirectTo;
}

/// A05 · رمز التحقق (فيجما 912:11435): بعد إنشاء الحساب (مع شريط الخطوات) أو تسجيل الدخول.
class OtpPage extends StatelessWidget {
  const OtpPage({required this.args, super.key});

  final OtpArgs args;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: BlocConsumer<OtpCubit, OtpState>(
        listenWhen: (previous, current) => previous.status != current.status,
        listener: (context, state) {
          switch (state.status) {
            case OtpStatus.verified:
              // الكيبورد بيتسكّر قبل الانتقال، عشان الرئيسية ما تنبني وهو مفتوح
              FocusManager.instance.primaryFocus?.unfocus();
              switch (args.purpose) {
                case OtpPurpose.login:
                  context.go(args.redirectTo ?? AppRoutes.home);
                case OtpPurpose.signUp:
                  context.go(
                    AppRoutes.accountReady,
                    extra: AccountReadyArgs(title: l10n.registerSuccessTitle, body: l10n.registerSuccessPhoneBody),
                  );
              }
            case OtpStatus.failure:
              unawaited(HapticFeedback.mediumImpact());
              context.showSnack(state.errorMessage ?? l10n.genericError, isError: true);
            case OtpStatus.resent:
              context.showSnack(l10n.otpResent);
            case OtpStatus.idle || OtpStatus.verifying || OtpStatus.resending:
              break;
          }
        },
        builder: (context, state) {
          final cubit = context.read<OtpCubit>();
          return Scaffold(
            backgroundColor: AppColors.scaffold,
            body: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  EtmamHeroHeader(
                    title: l10n.otpTitle,
                    subtitle: l10n.otpSentTo(state.challenge.phoneLastDigits),
                    bottom: args.purpose == OtpPurpose.signUp
                        ? EtmamStepsBar(labels: [l10n.otpStepPhone, l10n.otpStepCode, l10n.otpStepDone], current: 1)
                        : null,
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(AppSizes.screenPadding, 26, AppSizes.screenPadding, 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(l10n.otpEnterCode, style: AppTextStyles.bodySm),
                        const SizedBox(height: 12),
                        OtpInput(
                          length: state.challenge.codeLength,
                          value: state.code,
                          hasError: state.status == OtpStatus.failure,
                          onChanged: cubit.codeChanged,
                        ),
                        const SizedBox(height: 24),
                        OtpResendRow(
                          secondsLeft: state.secondsLeft,
                          countdown: state.countdown,
                          canResend: state.canResend,
                          onResend: cubit.resend,
                        ),
                        const SizedBox(height: 4),
                        TextButton(
                          onPressed: () => context.pop(),
                          style: TextButton.styleFrom(padding: EdgeInsets.zero, minimumSize: const Size(0, 36)),
                          child: Text(
                            l10n.otpChangeNumber,
                            style: AppTextStyles.bodySm.copyWith(color: AppColors.primary),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            bottomNavigationBar: SafeArea(
              minimum: const EdgeInsets.only(bottom: 12),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(AppSizes.screenPadding, 8, AppSizes.screenPadding, 8),
                child: EtmamPillButton(
                  label: l10n.confirm,
                  isLoading: state.status == OtpStatus.verifying,
                  onPressed: state.isComplete ? cubit.verify : null,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
