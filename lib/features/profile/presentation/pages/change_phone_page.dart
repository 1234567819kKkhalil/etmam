import 'dart:async';

import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/utils/phone_formatter.dart';
import 'package:etmam/core/utils/validators.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:etmam/core/widgets/etmam_bottom_sheet.dart';
import 'package:etmam/core/widgets/etmam_pill_button.dart';
import 'package:etmam/core/widgets/etmam_text_field.dart';
import 'package:etmam/core/widgets/etmam_toast.dart';
import 'package:etmam/features/auth/presentation/business/widgets/otp_input.dart';
import 'package:etmam/features/profile/domain/entities/account.dart';
import 'package:etmam/features/profile/presentation/cubit/account_forms_cubits.dart';
import 'package:etmam/features/profile/presentation/settings_ui.dart';
import 'package:etmam/features/profile/presentation/widgets/settings_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

/// ST03 / ST17 · رقم الجوال: الرقم الجديد ← رمز التحقق ← تم.
class ChangePhonePage extends StatefulWidget {
  const ChangePhonePage({required this.account, super.key});

  final MyAccount account;

  @override
  State<ChangePhonePage> createState() => _ChangePhonePageState();
}

class _ChangePhonePageState extends State<ChangePhonePage> {
  final _formKey = GlobalKey<FormState>();
  final _number = TextEditingController();
  late final Country _country = SettingsLabels.countryOf(widget.account.phone);

  @override
  void dispose() {
    _number.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    FocusScope.of(context).unfocus();
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final l10n = context.l10n;
    final cubit = context.read<PhoneChangeCubit>();
    final sent = await cubit.send('${_country.dialCode}${_number.text.replaceAll(' ', '')}');
    if (!mounted) return;
    if (!sent) {
      context.showSnack(cubit.state.errorMessage ?? l10n.genericError, isError: true);
      return;
    }
    // ST17
    showEtmamToast(
      context,
      title: l10n.codeSentTitle,
      subtitle: l10n.codeSentBody,
      icon: AppIcons.info,
      iconColor: AppColors.secondary,
    );
    final updated = await showEtmamBottomSheet<MyAccount>(
      context,
      title: l10n.confirmNewNumber,
      subtitle: l10n.otpSentTo(cubit.state.challenge?.phoneLastDigits ?? ''),
      child: BlocProvider.value(value: cubit, child: const _CodeSheet()),
    );
    if (updated == null || !mounted) return;
    unawaited(HapticFeedback.lightImpact());
    showEtmamToast(
      context,
      title: l10n.phoneChanged,
      subtitle: l10n.phoneChangedBody(PhoneFormatter.display(updated.phone)),
    );
    context.pop(updated);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocBuilder<PhoneChangeCubit, PhoneChangeState>(
      builder: (context, state) => Form(
        key: _formKey,
        child: SettingsScaffold(
          title: l10n.phoneNumber,
          children: [
            SettingsCard(
              children: [
                Text(l10n.currentNumber, style: AppTextStyles.caption.copyWith(color: AppColors.textMuted)),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        PhoneFormatter.display(widget.account.phone),
                        textDirection: TextDirection.ltr,
                        style: AppTextStyles.title.copyWith(
                          fontSize: 17,
                          fontWeight: FontWeight.w800,
                          color: AppColors.ink,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      l10n.verifiedShort,
                      style: AppTextStyles.caption.copyWith(
                        fontWeight: FontWeight.w700,
                        color: AppColors.verifiedBadge,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 14),
            SettingsCard(
              children: [
                EtmamTextField(
                  label: l10n.newNumber,
                  controller: _number,
                  hint: _country.phoneHint,
                  keyboardType: TextInputType.phone,
                  textDirection: TextDirection.ltr,
                  textAlign: TextAlign.end,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  maxLength: _country.phoneLength,
                  validator: Validators.phoneFor(_country),
                  helper: l10n.newNumberHelper,
                  suffix: Padding(
                    padding: const EdgeInsetsDirectional.only(end: 10),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          _country.dialCode,
                          textDirection: TextDirection.ltr,
                          style: AppTextStyles.bodySm.copyWith(color: AppColors.ink),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          width: 30,
                          height: 30,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(color: AppColors.lavender, borderRadius: BorderRadius.circular(8)),
                          child: const AppIcon(AppIcons.smartphone, size: 15, color: AppColors.primary),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            EtmamPillButton(
              label: l10n.sendVerificationCode,
              isLoading: state.step == PhoneChangeStep.sending,
              onPressed: _send,
            ),
          ],
        ),
      ),
    );
  }
}

/// شيت رمز التحقق للرقم الجديد.
class _CodeSheet extends StatefulWidget {
  const _CodeSheet();

  @override
  State<_CodeSheet> createState() => _CodeSheetState();
}

class _CodeSheetState extends State<_CodeSheet> {
  String _code = '';
  bool _error = false;

  Future<void> _confirm() async {
    final cubit = context.read<PhoneChangeCubit>();
    final account = await cubit.confirm(_code);
    if (!mounted) return;
    if (account == null) {
      unawaited(HapticFeedback.mediumImpact());
      setState(() => _error = true);
      context.showSnack(cubit.state.errorMessage ?? context.l10n.genericError, isError: true);
      return;
    }
    Navigator.of(context).pop(account);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocBuilder<PhoneChangeCubit, PhoneChangeState>(
      builder: (context, state) {
        final length = state.challenge?.codeLength ?? 4;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Directionality(
              textDirection: TextDirection.ltr,
              child: OtpInput(
                length: length,
                value: _code,
                hasError: _error,
                onChanged: (code) {
                  setState(() {
                    _code = code;
                    _error = false;
                  });
                  if (code.length == length) unawaited(_confirm());
                },
              ),
            ),
            const SizedBox(height: 18),
            EtmamPillButton(
              label: l10n.confirmNewNumber,
              isLoading: state.step == PhoneChangeStep.verifying,
              onPressed: _code.length == length ? _confirm : null,
            ),
          ],
        );
      },
    );
  }
}
