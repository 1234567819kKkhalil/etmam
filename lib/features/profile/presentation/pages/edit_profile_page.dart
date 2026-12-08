import 'dart:async';

import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/utils/validators.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:etmam/core/widgets/etmam_dropdown_field.dart';
import 'package:etmam/core/widgets/etmam_pill_button.dart';
import 'package:etmam/core/widgets/etmam_text_field.dart';
import 'package:etmam/core/widgets/etmam_toast.dart';
import 'package:etmam/features/profile/presentation/cubit/account_forms_cubits.dart';
import 'package:etmam/features/profile/presentation/widgets/account_avatar.dart';
import 'package:etmam/features/profile/presentation/widgets/settings_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

/// ST02 / ST15 · البيانات الشخصية.
class EditProfilePage extends StatefulWidget {
  const EditProfilePage({super.key});

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  static const int _bioLimit = 200;

  final _formKey = GlobalKey<FormState>();
  late final EditProfileCubit _cubit = context.read<EditProfileCubit>();
  late final _name = TextEditingController(text: _cubit.account.name);
  late final _city = TextEditingController(text: _cubit.account.city);
  late final _bio = TextEditingController(text: _cubit.account.bio);

  @override
  void dispose() {
    _name.dispose();
    _city.dispose();
    _bio.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final l10n = context.l10n;
    FocusScope.of(context).unfocus();
    if (!(_formKey.currentState?.validate() ?? false)) return;
    if (!_cubit.hasChanges(name: _name.text, city: _city.text, bio: _bio.text)) {
      showEtmamToast(context, title: l10n.noChanges, icon: AppIcons.info);
      return;
    }
    final updated = await _cubit.save(name: _name.text, city: _city.text, bio: _bio.text);
    if (!mounted) return;
    if (updated == null) {
      context.showSnack(_cubit.state.errorMessage ?? l10n.genericError, isError: true);
      return;
    }
    unawaited(HapticFeedback.lightImpact());
    // ST15: التوست فوق حسابي بعد الرجوع
    showEtmamToast(context, title: l10n.changesSaved, subtitle: l10n.changesSavedBody);
    context.pop(updated);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocBuilder<EditProfileCubit, EditProfileState>(
      builder: (context, state) => Form(
        key: _formKey,
        child: SettingsScaffold(
          title: l10n.personalInfo,
          bottomBar: EtmamPillButton(label: l10n.saveChanges, isLoading: state.saving, onPressed: _save),
          children: [
            Center(
              child: GestureDetector(
                onTap: () => unawaited(_cubit.pickAvatar()),
                child: Column(
                  children: [
                    Stack(
                      clipBehavior: Clip.none,
                      children: [
                        AccountAvatar(url: state.avatarPath ?? _cubit.account.avatarUrl, size: 92, ring: true),
                        PositionedDirectional(
                          end: -2,
                          bottom: 2,
                          child: Container(
                            width: 32,
                            height: 32,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: AppColors.primary,
                              shape: BoxShape.circle,
                              border: Border.all(color: AppColors.white, width: 2.5),
                            ),
                            child: const AppIcon(AppIcons.camera, size: 15, color: AppColors.white),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      l10n.changePhoto,
                      style: AppTextStyles.bodySm.copyWith(fontWeight: FontWeight.w700, color: AppColors.primary),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            SettingsCard(
              children: [
                EtmamTextField(
                  label: l10n.fullName,
                  controller: _name,
                  hint: l10n.fullNameHint,
                  validator: Validators.fullName,
                  textInputAction: TextInputAction.next,
                  autofillHints: const [AutofillHints.name],
                ),
                const SizedBox(height: 14),
                EtmamDropdownField<Country>(
                  label: l10n.country,
                  value: state.country,
                  items: Country.values,
                  itemLabel: (country) => country.nameAr,
                  onChanged: (country) {
                    if (country != null) _cubit.setCountry(country);
                  },
                ),
                const SizedBox(height: 14),
                EtmamTextField(
                  label: l10n.city,
                  controller: _city,
                  hint: l10n.cityHint,
                  validator: Validators.required,
                  textInputAction: TextInputAction.next,
                  suffix: const Padding(
                    padding: EdgeInsetsDirectional.only(end: 10),
                    child: _PinBadge(),
                  ),
                ),
                const SizedBox(height: 14),
                EtmamTextField(
                  label: l10n.bioLabel,
                  controller: _bio,
                  hint: l10n.bioHint,
                  maxLines: 3,
                  maxLength: _bioLimit,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _PinBadge extends StatelessWidget {
  const _PinBadge();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 30,
      height: 30,
      alignment: Alignment.center,
      decoration: BoxDecoration(color: AppColors.lavender, borderRadius: BorderRadius.circular(8)),
      child: const AppIcon(AppIcons.mapPin, size: 15, color: AppColors.primary),
    );
  }
}
