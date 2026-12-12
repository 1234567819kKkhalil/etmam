import 'dart:async';

import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/router/app_routes.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_sizes.dart';
import 'package:etmam/core/widgets/etmam_hero_header.dart';
import 'package:etmam/core/widgets/etmam_note_box.dart';
import 'package:etmam/core/widgets/etmam_phone_field.dart';
import 'package:etmam/core/widgets/etmam_pill_button.dart';
import 'package:etmam/core/widgets/etmam_terms_checkbox.dart';
import 'package:etmam/features/auth/presentation/account_type_ui.dart';
import 'package:etmam/features/auth/presentation/cubit/register_cubit.dart';
import 'package:etmam/features/auth/presentation/cubit/register_state.dart';
import 'package:etmam/features/auth/presentation/otp/pages/otp_page.dart';
import 'package:etmam/features/auth/presentation/widgets/auth_footer_link.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

/// إنشاء حساب لأي نوع (بائع / مشتري، تمويل، وكالة، موزّع، منتجات، مصنع): رقم الجوال بس ← رمز تحقق.
/// باقي البيانات بتنطلب بـ «توثيق الحساب»، والاسم لحاله أول ما يضيف إعلان.
/// زر «إرسال الرمز» معطّل لحد ما يكتب الرقم وتنعلّم الشروط.
class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final _phoneController = TextEditingController();

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    FocusScope.of(context).unfocus();
    await context.read<RegisterCubit>().submit(phone: _phoneController.text);
  }

  Future<void> _openOtp(RegisterState state) async {
    final challenge = state.challenge;
    if (challenge == null) return;
    final cubit = context.read<RegisterCubit>();
    await context.push<void>(
      AppRoutes.verifyOtp,
      extra: OtpArgs(challenge: challenge, purpose: OtpPurpose.signUp),
    );
    // رجع من رمز التحقق («تغيير الرقم»)
    if (mounted) cubit.resetStatus();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: AppColors.scaffold,
        body: BlocConsumer<RegisterCubit, RegisterState>(
          listenWhen: (previous, current) => previous.status != current.status,
          listener: (context, state) {
            if (state.status == RegisterStatus.otpSent) {
              unawaited(_openOtp(state));
            } else if (state.status == RegisterStatus.failure) {
              context.showSnack(state.errorMessage ?? l10n.genericError, isError: true);
            }
          },
          builder: (context, state) {
            final cubit = context.read<RegisterCubit>();
            return SingleChildScrollView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              child: Column(
                children: [
                  EtmamHeroHeader(
                    title: state.accountType.registerTitle(l10n, state.businessKind),
                    subtitle: l10n.registerPhoneSubtitle,
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(AppSizes.screenPadding, 32, AppSizes.screenPadding, AppSizes.lg),
                    child: AutofillGroup(
                      child: Form(
                        key: _formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            EtmamPhoneField(
                              label: l10n.phone,
                              helper: l10n.phoneOtpHelper,
                              controller: _phoneController,
                              country: state.country,
                              onCountryChanged: cubit.selectCountry,
                            ),
                            const SizedBox(height: 14),
                            EtmamTermsCheckbox(
                              value: state.acceptedTerms,
                              onChanged: (accepted) => cubit.setTermsAccepted(accepted: accepted),
                            ),
                            const SizedBox(height: 14),
                            EtmamNoteBox(l10n.registerLaterNote),
                            const SizedBox(height: 16),
                            const HaveAccountLink(),
                            const SizedBox(height: 34),
                            ListenableBuilder(
                              listenable: _phoneController,
                              builder: (context, _) => EtmamPillButton(
                                label: l10n.sendCode,
                                isLoading: state.isSubmitting,
                                onPressed: _phoneController.text.isNotEmpty && state.acceptedTerms ? _submit : null,
                              ),
                            ),
                            SizedBox(height: MediaQuery.paddingOf(context).bottom),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
