import 'dart:async';
import 'dart:math' as math;

import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/core/di/injection.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/router/app_routes.dart';
import 'package:etmam/core/session/session_manager.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_sizes.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/utils/validators.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:etmam/core/widgets/etmam_hero_header.dart';
import 'package:etmam/core/widgets/etmam_phone_field.dart';
import 'package:etmam/core/widgets/etmam_pill_button.dart';
import 'package:etmam/core/widgets/etmam_text_field.dart';
import 'package:etmam/features/auth/presentation/cubit/login_cubit.dart';
import 'package:etmam/features/auth/presentation/cubit/login_state.dart';
import 'package:etmam/features/auth/presentation/widgets/auth_footer_link.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

/// تسجيل الدخول (فيجما 65:174 فاضي، 65:231 معبّى).
/// الهيدر بالشعار، الحقول تحته بـ 32، و«ما عندك حساب؟» وزر الدخول ثابتين تحت.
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
  final _passwordController = TextEditingController();
  late Country _country = getIt<SessionManager>().country;
  bool _rememberMe = true;

  @override
  void dispose() {
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    FocusScope.of(context).unfocus();
    unawaited(
      context.read<LoginCubit>().login(
        phone: '${_country.dialCode}${_phoneController.text.trim()}',
        password: _passwordController.text,
      ),
    );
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
          listener: (context, state) {
            if (state.status == LoginStatus.success) {
              context.go(widget.redirectTo ?? AppRoutes.home);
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
                            controller: _phoneController,
                            country: _country,
                            onCountryChanged: (country) => setState(() => _country = country),
                          ),
                          const SizedBox(height: 16),
                          EtmamTextField(
                            label: l10n.password,
                            controller: _passwordController,
                            isPassword: true,
                            iconAsset: AppIcons.lock,
                            textInputAction: TextInputAction.done,
                            autofillHints: const [AutofillHints.password],
                            validator: Validators.password,
                          ),
                          const SizedBox(height: 16),
                          SizedBox(
                            height: 24,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                _RememberMe(
                                  value: _rememberMe,
                                  onChanged: (value) => setState(() => _rememberMe = value),
                                ),
                                GestureDetector(
                                  onTap: () => context.push(AppRoutes.forgotPassword),
                                  behavior: HitTestBehavior.opaque,
                                  child: Text(
                                    l10n.forgotPassword,
                                    style: AppTextStyles.bodySm.copyWith(color: AppColors.secondary),
                                  ),
                                ),
                              ],
                            ),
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

/// «تذكّرني» مع مربع 22 بزوايا 7 (فيجما 65:277).
class _RememberMe extends StatelessWidget {
  const _RememberMe({required this.value, required this.onChanged});

  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      checked: value,
      child: GestureDetector(
        onTap: () => onChanged(!value),
        behavior: HitTestBehavior.opaque,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              width: 22,
              height: 22,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: value ? AppColors.primary : AppColors.white,
                borderRadius: BorderRadius.circular(7),
                border: value ? null : Border.all(color: AppColors.borderStrong, width: 1.5),
              ),
              child: value ? const AppIcon(AppIcons.check, size: 13, color: AppColors.white) : null,
            ),
            const SizedBox(width: 8),
            Text(context.l10n.rememberMe, style: AppTextStyles.bodySm.copyWith(color: AppColors.ink)),
          ],
        ),
      ),
    );
  }
}
