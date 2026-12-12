import 'dart:async';
import 'dart:math' as math;

import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/core/di/injection.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/router/app_routes.dart';
import 'package:etmam/core/session/session_manager.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_sizes.dart';
import 'package:etmam/core/widgets/etmam_hero_header.dart';
import 'package:etmam/core/widgets/etmam_phone_field.dart';
import 'package:etmam/core/widgets/etmam_pill_button.dart';
import 'package:etmam/features/auth/presentation/cubit/login_cubit.dart';
import 'package:etmam/features/auth/presentation/cubit/login_state.dart';
import 'package:etmam/features/auth/presentation/otp/pages/otp_page.dart';
import 'package:etmam/features/auth/presentation/widgets/auth_footer_link.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

/// تسجيل الدخول (فيجما 65:174 فاضي، 65:231 معبّى): رقم الجوال بس ← رمز تحقق (بدون كلمة مرور).
/// الهيدر بالشعار، الحقل تحته بـ 32، و«ما عندك حساب؟» وزر الدخول ثابتين تحت.
class LoginPage extends StatefulWidget {
  const LoginPage({super.key, this.redirectTo});

  /// الشاشة المحمية اللي حاول يفوتها قبل ما ينطلب منه تسجيل الدخول.
  final String? redirectTo;

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _phoneController = TextEditingController();
  late Country _country = getIt<SessionManager>().country;

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    FocusScope.of(context).unfocus();
    unawaited(context.read<LoginCubit>().requestOtp(phone: '${_country.dialCode}${_phoneController.text.trim()}'));
  }

  Future<void> _openOtp(LoginState state) async {
    final challenge = state.challenge;
    if (challenge == null) return;
    final cubit = context.read<LoginCubit>();
    await context.push<void>(
      AppRoutes.verifyOtp,
      extra: OtpArgs(challenge: challenge, purpose: OtpPurpose.login, redirectTo: widget.redirectTo),
    );
    // رجع من رمز التحقق («تغيير الرقم»)
    if (mounted) cubit.resetStatus();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    // فيجما: الزر 22 فوق آخر الشاشة، أو فوق شريط النظام إذا كان أعلى
    final bottomGap = math.max(22, MediaQuery.paddingOf(context).bottom + 8).toDouble();

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: AppColors.scaffold,
        body: BlocConsumer<LoginCubit, LoginState>(
          listenWhen: (previous, current) => previous.status != current.status,
          listener: (context, state) {
            if (state.status == LoginStatus.otpSent) {
              unawaited(_openOtp(state));
            } else if (state.status == LoginStatus.failure) {
              context.showSnack(state.errorMessage ?? l10n.genericError, isError: true);
            }
          },
          builder: (context, state) => Form(
            key: _formKey,
            child: Column(
              children: [
                EtmamHeroHeader(title: l10n.welcomeBack, subtitle: l10n.loginSubtitle, showLogo: true),
                Expanded(
                  child: SingleChildScrollView(
                    keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
                    padding: const EdgeInsets.fromLTRB(AppSizes.screenPadding, 32, AppSizes.screenPadding, 16),
                    child: AutofillGroup(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          EtmamPhoneField(
                            label: l10n.phone,
                            helper: l10n.phoneOtpHelper,
                            controller: _phoneController,
                            country: _country,
                            onCountryChanged: (country) => setState(() => _country = country),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.fromLTRB(AppSizes.screenPadding, 0, AppSizes.screenPadding, bottomGap),
                  child: Column(
                    children: [
                      AuthFooterLink(
                        prompt: l10n.noAccount,
                        link: l10n.createNewAccountLink,
                        onTap: () => context.push(AppRoutes.accountType),
                      ),
                      const SizedBox(height: 36),
                      EtmamPillButton(label: l10n.login, isLoading: state.isLoading, onPressed: _submit),
                    ],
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
