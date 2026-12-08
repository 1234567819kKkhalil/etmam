import 'dart:async';

import 'package:etmam/core/bloc/load_status.dart';
import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/utils/password_rules.dart';
import 'package:etmam/core/utils/time_ago.dart';
import 'package:etmam/core/utils/validators.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:etmam/core/widgets/etmam_pill_button.dart';
import 'package:etmam/core/widgets/etmam_text_field.dart';
import 'package:etmam/core/widgets/etmam_toast.dart';
import 'package:etmam/features/profile/domain/entities/account.dart';
import 'package:etmam/features/profile/presentation/cubit/account_forms_cubits.dart';
import 'package:etmam/features/profile/presentation/widgets/settings_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// ST04 / ST16 · كلمة المرور والأمان.
class SecurityPage extends StatefulWidget {
  const SecurityPage({super.key});

  @override
  State<SecurityPage> createState() => _SecurityPageState();
}

class _SecurityPageState extends State<SecurityPage> {
  final _formKey = GlobalKey<FormState>();
  final _current = TextEditingController();
  final _password = TextEditingController();
  final _confirm = TextEditingController();

  @override
  void dispose() {
    _current.dispose();
    _password.dispose();
    _confirm.dispose();
    super.dispose();
  }

  Future<void> _updatePassword() async {
    FocusScope.of(context).unfocus();
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final l10n = context.l10n;
    final cubit = context.read<SecurityCubit>();
    final ok = await cubit.changePassword(current: _current.text, password: _password.text);
    if (!mounted) return;
    if (!ok) {
      context.showSnack(cubit.state.errorMessage ?? l10n.genericError, isError: true);
      return;
    }
    unawaited(HapticFeedback.lightImpact());
    _formKey.currentState?.reset();
    for (final controller in [_current, _password, _confirm]) {
      controller.clear();
    }
    // ST16
    showEtmamToast(context, title: l10n.passwordUpdated, subtitle: l10n.passwordUpdatedBody);
  }

  Future<void> _toggle(Future<bool> Function() run) async {
    final cubit = context.read<SecurityCubit>();
    final ok = await run();
    if (!mounted || ok) return;
    context.showSnack(cubit.state.errorMessage ?? context.l10n.genericError, isError: true);
  }

  Future<void> _signOut(LoggedDevice device) async {
    final cubit = context.read<SecurityCubit>();
    final l10n = context.l10n;
    final ok = await cubit.signOutDevice(device);
    if (!mounted) return;
    if (!ok) {
      context.showSnack(cubit.state.errorMessage ?? l10n.genericError, isError: true);
      return;
    }
    showEtmamToast(context, title: l10n.deviceSignedOut(device.name), icon: AppIcons.logOut);
  }

  String? _validateNew(String? value) {
    final rules = PasswordRules(value ?? '', _confirm.text);
    if (!rules.hasMinLength || !rules.hasUpperAndDigit) return context.l10n.passwordWeak;
    return null;
  }

  String? _validateConfirm(String? value) =>
      (value ?? '') == _password.text ? null : context.l10n.passwordMismatch;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocBuilder<SecurityCubit, SecurityState>(
      builder: (context, state) {
        final cubit = context.read<SecurityCubit>();
        final settings = state.settings;
        return SettingsScaffold(
          title: l10n.securitySettings,
          children: [
            Form(
              key: _formKey,
              child: SettingsCard(
                title: l10n.changePasswordTitle,
                children: [
                  EtmamTextField(
                    label: l10n.currentPasswordLabel,
                    controller: _current,
                    isPassword: true,
                    textDirection: TextDirection.ltr,
                    autofillHints: const [AutofillHints.password],
                    validator: Validators.required,
                    textInputAction: TextInputAction.next,
                  ),
                  const SizedBox(height: 14),
                  EtmamTextField(
                    label: l10n.newPasswordLabel,
                    controller: _password,
                    isPassword: true,
                    textDirection: TextDirection.ltr,
                    autofillHints: const [AutofillHints.newPassword],
                    helper: l10n.passwordRulesHelper,
                    validator: _validateNew,
                    textInputAction: TextInputAction.next,
                  ),
                  const SizedBox(height: 14),
                  EtmamTextField(
                    label: l10n.confirmPasswordLabel,
                    controller: _confirm,
                    isPassword: true,
                    textDirection: TextDirection.ltr,
                    validator: _validateConfirm,
                    textInputAction: TextInputAction.done,
                  ),
                  const SizedBox(height: 18),
                  EtmamPillButton(
                    label: l10n.updatePassword,
                    isLoading: state.savingPassword,
                    onPressed: _updatePassword,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            SettingsCard(
              title: l10n.protectionTitle,
              children: [
                SettingsSwitchRow(
                  title: l10n.twoFactorTitle,
                  body: l10n.twoFactorBody,
                  value: settings.twoFactor,
                  onChanged: state.status == LoadStatus.ready
                      ? (enabled) => unawaited(_toggle(() => cubit.setTwoFactor(enabled: enabled)))
                      : null,
                ),
                const Divider(height: 1, color: AppColors.divider),
                SettingsSwitchRow(
                  title: l10n.biometricTitle,
                  body: l10n.biometricBody,
                  value: settings.biometric,
                  onChanged: state.status == LoadStatus.ready
                      ? (enabled) => unawaited(_toggle(() => cubit.setBiometric(enabled: enabled)))
                      : null,
                ),
              ],
            ),
            const SizedBox(height: 14),
            SettingsCard(
              title: l10n.devicesTitle,
              children: [
                if (state.status != LoadStatus.ready)
                  SettingsLoadView(status: state.status, message: state.errorMessage, onRetry: cubit.load, height: 120)
                else
                  for (final (index, device) in settings.devices.indexed) ...[
                    if (index > 0) const SizedBox(height: 10),
                    _DeviceTile(device: device, onSignOut: () => unawaited(_signOut(device))),
                  ],
              ],
            ),
          ],
        );
      },
    );
  }
}

class _DeviceTile extends StatelessWidget {
  const _DeviceTile({required this.device, required this.onSignOut});

  final LoggedDevice device;
  final VoidCallback onSignOut;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final title = device.location.isEmpty ? device.name : '${device.location} · ${device.name}';
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: AppColors.surfaceSoft, borderRadius: BorderRadius.circular(16)),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            alignment: Alignment.center,
            decoration: const BoxDecoration(color: AppColors.lavender, shape: BoxShape.circle),
            child: AppIcon(device.isMobile ? AppIcons.smartphone : AppIcons.laptop, size: 18, color: AppColors.primary),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.bodySm.copyWith(fontWeight: FontWeight.w700, color: AppColors.ink),
                ),
                const SizedBox(height: 2),
                Text(
                  device.isCurrent ? l10n.thisDeviceActive : l10n.lastActive(TimeAgo.format(device.lastActiveAt)),
                  style: AppTextStyles.tinyMedium.copyWith(
                    color: device.isCurrent ? AppColors.primary : AppColors.textMuted,
                  ),
                ),
              ],
            ),
          ),
          if (!device.isCurrent)
            TextButton(
              onPressed: onSignOut,
              style: TextButton.styleFrom(foregroundColor: AppColors.expired),
              child: Text(
                l10n.signOutDevice,
                style: AppTextStyles.caption.copyWith(fontWeight: FontWeight.w700, color: AppColors.expired),
              ),
            ),
        ],
      ),
    );
  }
}
