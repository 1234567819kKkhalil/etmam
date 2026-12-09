import 'dart:async';

import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/router/app_routes.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_sizes.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/widgets/etmam_hero_header.dart';
import 'package:etmam/core/widgets/etmam_pill_button.dart';
import 'package:etmam/features/auth/presentation/business/business_flow_config.dart';
import 'package:etmam/features/auth/presentation/business/business_form_controllers.dart';
import 'package:etmam/features/auth/presentation/business/cubit/business_register_cubit.dart';
import 'package:etmam/features/auth/presentation/business/cubit/business_register_state.dart';
import 'package:etmam/features/auth/presentation/business/pages/otp_page.dart';
import 'package:etmam/features/auth/presentation/business/widgets/company_step.dart';
import 'package:etmam/features/auth/presentation/business/widgets/operations_step.dart';
import 'package:etmam/features/auth/presentation/business/widgets/person_step.dart';
import 'package:etmam/features/auth/presentation/business/widgets/verification_step.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

/// إنشاء حساب وكالة / موزّع / منتجات / مصنع (فيجما A02 → A04).
/// صفحة وحدة بتعرض الخطوة الحالية حسب [BusinessFlowConfig]، والانتقال Dissolve 0.25s مثل فيجما.
class BusinessRegisterPage extends StatefulWidget {
  const BusinessRegisterPage({super.key});

  @override
  State<BusinessRegisterPage> createState() => _BusinessRegisterPageState();
}

class _BusinessRegisterPageState extends State<BusinessRegisterPage> {
  final _controllers = BusinessFormControllers();
  final _scrollController = ScrollController();

  /// Form واحد حوالين الخطوة الحالية: الخطوات القديمة بتنشال، فـ validate بيفحص بس الحالية.
  final _formKey = GlobalKey<FormState>();

  static const _transition = Duration(milliseconds: 250);

  @override
  void dispose() {
    _controllers.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  bool _validateCurrent() => _formKey.currentState?.validate() ?? false;

  Future<void> _onPrimary({bool skipVerification = false}) async {
    final cubit = context.read<BusinessRegisterCubit>();
    // «تخطّي التوثيق» ما بيفحص حقول التوثيق، بس الشروط لازم تنعلّم
    if (!skipVerification && !_validateCurrent()) return;
    if (skipVerification && !cubit.state.acceptedTerms) {
      _validateCurrent();
      return;
    }
    FocusScope.of(context).unfocus();
    if (cubit.isLastStep) {
      await cubit.submit(_controllers.values, skipVerification: skipVerification);
    } else {
      cubit.nextStep();
    }
  }

  void _onBack() {
    if (!context.read<BusinessRegisterCubit>().previousStep()) context.pop();
  }

  Widget _stepBody(BusinessStep step, int number) => switch (step) {
    BusinessStep.person => PersonStep(number: number, controllers: _controllers),
    BusinessStep.company => CompanyStep(number: number, controllers: _controllers),
    BusinessStep.operations => OperationsStep(number: number, controllers: _controllers),
    BusinessStep.verification => VerificationStep(number: number, controllers: _controllers),
  };

  Future<void> _openOtp(BusinessRegisterState state) async {
    final cubit = context.read<BusinessRegisterCubit>();
    final challenge = state.challenge;
    if (challenge == null) return;
    await context.push(
      AppRoutes.verifyOtp,
      extra: OtpArgs(
        challenge: challenge,
        config: cubit.config,
        personName: _controllers.fullName.text.trim().split(' ').first,
        companyName: _controllers.companyName.text.trim(),
      ),
    );
    // رجع من رمز التحقق (تغيير الرقم): بنرجع للخطوة الأولى عشان يعدّل الجوال
    if (mounted) cubit.resetStatus();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.read<BusinessRegisterCubit>();
    final config = cubit.config;

    return BlocConsumer<BusinessRegisterCubit, BusinessRegisterState>(
      listenWhen: (previous, current) =>
          previous.status != current.status || previous.stepIndex != current.stepIndex,
      listener: (context, state) {
        if (state.status == BusinessRegisterStatus.otpSent) {
          unawaited(_openOtp(state));
        } else if (state.status == BusinessRegisterStatus.failure) {
          context.showSnack(state.errorMessage ?? l10n.genericError, isError: true);
        }
        if (_scrollController.hasClients) {
          _scrollController.animateTo(0, duration: _transition, curve: Curves.easeOut);
        }
      },
      builder: (context, state) {
        final step = config.steps[state.stepIndex];
        final total = config.steps.length;
        final isLast = cubit.isLastStep;
        final primaryLabel = isLast
            ? config.submitLabel(l10n)
            : l10n.nextTo(config.stepTitle(config.steps[state.stepIndex + 1], l10n));

        return PopScope(
          canPop: state.stepIndex == 0,
          onPopInvokedWithResult: (didPop, _) {
            if (!didPop) cubit.previousStep();
          },
          child: AnnotatedRegion<SystemUiOverlayStyle>(
            value: SystemUiOverlayStyle.light,
            child: Scaffold(
              backgroundColor: AppColors.scaffold,
              body: SingleChildScrollView(
                controller: _scrollController,
                keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
                child: Column(
                  children: [
                    EtmamHeroHeader(
                      title: config.title(l10n),
                      subtitle: l10n.stepProgress(state.stepIndex + 1, total, config.stepTitle(step, l10n)),
                      progress: (state.stepIndex + 1) / total,
                      onBack: _onBack,
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(AppSizes.screenPadding, 14, AppSizes.screenPadding, 24),
                      child: Form(
                        key: _formKey,
                        child: AnimatedSwitcher(
                          duration: _transition,
                          switchInCurve: Curves.easeOut,
                          switchOutCurve: Curves.easeOut,
                          layoutBuilder: (current, previous) => Stack(children: [...previous, ?current]),
                          child: AutofillGroup(
                            key: ValueKey(state.stepIndex),
                            child: _stepBody(step, state.stepIndex + 1),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              bottomNavigationBar: SafeArea(
                minimum: const EdgeInsets.only(bottom: 12),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(AppSizes.screenPadding, 8, AppSizes.screenPadding, 4),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      EtmamPillButton(label: primaryLabel, isLoading: state.isSubmitting, onPressed: _onPrimary),
                      if (isLast && !config.verificationRequired)
                        TextButton(
                          onPressed: state.isSubmitting ? null : () => _onPrimary(skipVerification: true),
                          child: Text(
                            l10n.skipVerification,
                            style: AppTextStyles.bodySm.copyWith(color: AppColors.textSecondary),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
