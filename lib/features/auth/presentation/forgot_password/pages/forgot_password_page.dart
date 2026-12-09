import 'dart:async';
import 'dart:math' as math;

import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/router/app_routes.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_sizes.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/utils/password_rules.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:etmam/core/widgets/etmam_hero_header.dart';
import 'package:etmam/core/widgets/etmam_note_box.dart';
import 'package:etmam/core/widgets/etmam_phone_field.dart';
import 'package:etmam/core/widgets/etmam_pill_button.dart';
import 'package:etmam/core/widgets/etmam_steps_bar.dart';
import 'package:etmam/core/widgets/etmam_text_field.dart';
import 'package:etmam/features/auth/presentation/business/widgets/otp_input.dart';
import 'package:etmam/features/auth/presentation/business/widgets/otp_resend_row.dart';
import 'package:etmam/features/auth/presentation/forgot_password/cubit/forgot_password_cubit.dart';
import 'package:etmam/features/auth/presentation/forgot_password/cubit/forgot_password_state.dart';
import 'package:etmam/features/auth/presentation/forgot_password/widgets/password_rules_list.dart';
import 'package:etmam/features/auth/presentation/pages/account_ready_page.dart';
import 'package:etmam/features/auth/presentation/widgets/auth_footer_link.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

/// نسيت كلمة المرور (فيجما 76:562): 10 رقم الجوال ← 11 رمز التحقق ← 12 كلمة جديدة ← 13 تم.
/// الخطوات التلاتة بنفس الصفحة وبتتبدّل بـ Dissolve، وشاشة «تم» صفحة النجاح البنفسجية.
class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({super.key});

  @override
  State<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  final _phoneFormKey = GlobalKey<FormState>();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();

  late final Listenable _passwords = Listenable.merge([_passwordController, _confirmController]);

  static const Duration _switchDuration = Duration(milliseconds: 250);

  ForgotPasswordCubit get _cubit => context.read<ForgotPasswordCubit>();

  PasswordRules get _rules => PasswordRules(_passwordController.text, _confirmController.text);

  @override
  void dispose() {
    _phoneController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  void _sendCode() {
    if (!(_phoneFormKey.currentState?.validate() ?? false)) return;
    FocusScope.of(context).unfocus();
    unawaited(_cubit.sendCode(_phoneController.text.replaceAll(' ', '')));
  }

  void _savePassword() {
    if (!_rules.isValid) return;
    FocusScope.of(context).unfocus();
    unawaited(_cubit.savePassword(_passwordController.text));
  }

  /// سهم الهيدر: بيرجع خطوة، ومن أول خطوة بيسكّر الصفحة.
  void _back() {
    if (!_cubit.back()) Navigator.of(context).maybePop();
  }

  void _onStateChanged(BuildContext context, ForgotPasswordState state) {
    final l10n = context.l10n;
    switch (state.status) {
      case ForgotPasswordStatus.failure:
        unawaited(HapticFeedback.mediumImpact());
        context.showSnack(state.errorMessage ?? l10n.genericError, isError: true);
      case ForgotPasswordStatus.resent:
        context.showSnack(l10n.otpResent);
      case ForgotPasswordStatus.completed:
        context.go(
          AppRoutes.accountReady,
          extra: AccountReadyArgs(
            title: l10n.passwordChangedTitle,
            body: l10n.passwordChangedBody,
            icon: AppIcons.lock,
            actionLabel: l10n.login,
            actionRoute: AppRoutes.login,
            celebrate: false,
          ),
        );
      case ForgotPasswordStatus.idle || ForgotPasswordStatus.loading:
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: BlocConsumer<ForgotPasswordCubit, ForgotPasswordState>(
        listenWhen: (previous, current) => previous.status != current.status,
        listener: _onStateChanged,
        builder: (context, state) => PopScope(
          canPop: state.step == ForgotPasswordStep.phone && !state.isLoading,
          onPopInvokedWithResult: (didPop, _) {
            if (!didPop) _cubit.back();
          },
          child: Scaffold(
            backgroundColor: AppColors.scaffold,
            body: AnimatedSwitcher(
              duration: _switchDuration,
              switchInCurve: Curves.easeOut,
              switchOutCurve: Curves.easeOut,
              child: SingleChildScrollView(
                key: ValueKey(state.step),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _header(state),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(AppSizes.screenPadding, 26, AppSizes.screenPadding, 24),
                      child: _stepBody(state),
                    ),
                  ],
                ),
              ),
            ),
            // فيجما: الزر 22 فوق آخر الشاشة، أو فوق شريط النظام إذا كان أعلى
            bottomNavigationBar: Padding(
              padding: EdgeInsets.fromLTRB(
                AppSizes.screenPadding,
                8,
                AppSizes.screenPadding,
                math.max(22, MediaQuery.paddingOf(context).bottom + 8).toDouble(),
              ),
              child: AnimatedSwitcher(
                duration: _switchDuration,
                child: KeyedSubtree(key: ValueKey(state.step), child: _bottomAction(state)),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _header(ForgotPasswordState state) {
    final l10n = context.l10n;
    final (title, subtitle) = switch (state.step) {
      ForgotPasswordStep.phone => (l10n.forgotPassword, l10n.forgotSubtitle),
      ForgotPasswordStep.code => (
        l10n.otpTitle,
        l10n.resetCodeSent(state.challenge?.codeLength ?? 4, state.challenge?.phoneLastDigits ?? ''),
      ),
      ForgotPasswordStep.newPassword => (l10n.newPasswordTitle, l10n.newPasswordSubtitle),
    };

    return EtmamHeroHeader(
      title: title,
      subtitle: subtitle,
      onBack: _back,
      bottom: EtmamStepsBar(
        labels: [l10n.resetStepPhone, l10n.otpStepCode, l10n.resetStepPassword],
        current: state.step.index,
      ),
    );
  }

  Widget _stepBody(ForgotPasswordState state) => switch (state.step) {
    ForgotPasswordStep.phone => _PhoneStep(
      formKey: _phoneFormKey,
      controller: _phoneController,
      state: state,
      onCountryChanged: _cubit.countryChanged,
    ),
    ForgotPasswordStep.code => _CodeStep(state: state, cubit: _cubit),
    ForgotPasswordStep.newPassword => ListenableBuilder(
      listenable: _passwords,
      builder: (context, _) => _NewPasswordStep(
        passwordController: _passwordController,
        confirmController: _confirmController,
        rules: _rules,
      ),
    ),
  };

  Widget _bottomAction(ForgotPasswordState state) {
    final l10n = context.l10n;
    return switch (state.step) {
      ForgotPasswordStep.phone => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AuthFooterLink(
            prompt: l10n.rememberedIt,
            link: l10n.loginLink,
            onTap: () => context.canPop() ? context.pop() : context.go(AppRoutes.login),
          ),
          const SizedBox(height: 36),
          ListenableBuilder(
            listenable: _phoneController,
            builder: (context, _) => EtmamPillButton(
              label: l10n.sendCode,
              isLoading: state.isLoading,
              onPressed: _phoneController.text.replaceAll(' ', '').length == state.country.phoneLength
                  ? _sendCode
                  : null,
            ),
          ),
        ],
      ),
      ForgotPasswordStep.code => EtmamPillButton(
        label: l10n.confirm,
        isLoading: state.isLoading,
        onPressed: state.isCodeComplete ? _cubit.verifyCode : null,
      ),
      ForgotPasswordStep.newPassword => ListenableBuilder(
        listenable: _passwords,
        builder: (context, _) => EtmamPillButton(
          label: l10n.savePassword,
          isLoading: state.isLoading,
          onPressed: _rules.isValid ? _savePassword : null,
        ),
      ),
    };
  }
}

/// 10 · رقم الجوال.
class _PhoneStep extends StatelessWidget {
  const _PhoneStep({
    required this.formKey,
    required this.controller,
    required this.state,
    required this.onCountryChanged,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController controller;
  final ForgotPasswordState state;
  final ValueChanged<Country> onCountryChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Form(
      key: formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          EtmamPhoneField(
            label: l10n.phone,
            controller: controller,
            country: state.country,
            onCountryChanged: onCountryChanged,
            textInputAction: TextInputAction.done,
          ),
          const SizedBox(height: 24),
          EtmamNoteBox(l10n.resetSmsNote, tone: EtmamNoteTone.secondary),
        ],
      ),
    );
  }
}

/// 11 · رمز التحقق.
class _CodeStep extends StatelessWidget {
  const _CodeStep({required this.state, required this.cubit});

  final ForgotPasswordState state;
  final ForgotPasswordCubit cubit;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l10n.otpEnterCode, style: AppTextStyles.bodySm),
        const SizedBox(height: 12),
        OtpInput(
          length: state.challenge?.codeLength ?? 4,
          value: state.code,
          hasError: state.hasCodeError,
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
          onPressed: state.isLoading ? null : cubit.changeNumber,
          style: TextButton.styleFrom(padding: EdgeInsets.zero, minimumSize: const Size(0, 36)),
          child: Text(l10n.otpChangeNumber, style: AppTextStyles.bodySm.copyWith(color: AppColors.primary)),
        ),
      ],
    );
  }
}

/// 12 · كلمة جديدة: الحقلين وتحتهم الشروط.
class _NewPasswordStep extends StatelessWidget {
  const _NewPasswordStep({
    required this.passwordController,
    required this.confirmController,
    required this.rules,
  });

  final TextEditingController passwordController;
  final TextEditingController confirmController;
  final PasswordRules rules;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AutofillGroup(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          EtmamTextField(
            label: l10n.newPasswordLabel,
            controller: passwordController,
            isPassword: true,
            iconAsset: AppIcons.lock,
            textInputAction: TextInputAction.next,
            autofillHints: const [AutofillHints.newPassword],
          ),
          const SizedBox(height: 16),
          EtmamTextField(
            label: l10n.confirmPasswordLabel,
            controller: confirmController,
            isPassword: true,
            iconAsset: AppIcons.lock,
            textInputAction: TextInputAction.done,
            autofillHints: const [AutofillHints.newPassword],
            // لما تتطابق الكلمتين بيطلع صح برتقالي مكان زر الإظهار (مثل فيجما)
            suffix: rules.matches ? const _MatchBadge() : null,
          ),
          const SizedBox(height: 16),
          PasswordRulesList(rules: rules),
        ],
      ),
    );
  }
}

/// الصح البرتقالي 20×20 جوا حقل التأكيد.
class _MatchBadge extends StatelessWidget {
  const _MatchBadge();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.only(start: 8, end: 13),
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: 1),
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOutBack,
        builder: (context, value, child) => Transform.scale(scale: value, child: child),
        child: Container(
          width: 20,
          height: 20,
          alignment: Alignment.center,
          decoration: const BoxDecoration(color: AppColors.secondary, shape: BoxShape.circle),
          child: const AppIcon(AppIcons.check, size: 11, color: AppColors.white),
        ),
      ),
    );
  }
}
