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
import 'package:etmam/features/auth/presentation/business/business_flow_config.dart';
import 'package:etmam/features/auth/presentation/business/cubit/otp_cubit.dart';
import 'package:etmam/features/auth/presentation/business/cubit/otp_state.dart';
import 'package:etmam/features/auth/presentation/business/widgets/otp_input.dart';
import 'package:etmam/features/auth/presentation/business/widgets/otp_resend_row.dart';
import 'package:etmam/features/auth/presentation/pages/account_ready_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

/// اللي بتحتاجه شاشة رمز التحقق من خطوات التسجيل.
class OtpArgs {
  const OtpArgs({
    required this.challenge,
    required this.config,
    required this.personName,
    required this.companyName,
  });

  final OtpChallenge challenge;
  final BusinessFlowConfig config;
  final String personName;
  final String companyName;
}

/// A05 · رمز التحقق (فيجما 912:11435).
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
              context.go(
                AppRoutes.accountReady,
                extra: AccountReadyArgs(
                  title: l10n.joinTitle,
                  body: args.config.joinBody(l10n, name: args.personName, company: args.companyName),
                ),
              );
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
                    subtitle: args.config.otpMessage(l10n, state.challenge.phoneLastDigits),
                    bottom: EtmamStepsBar(
                      labels: [l10n.otpStepAccount, l10n.otpStepCode, l10n.otpStepDone],
                      current: 1,
                    ),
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
