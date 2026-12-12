import 'dart:async';

import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/constants/cities.dart';
import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/utils/validators.dart';
import 'package:etmam/core/widgets/etmam_dropdown_field.dart';
import 'package:etmam/core/widgets/etmam_note_box.dart';
import 'package:etmam/core/widgets/etmam_pill_button.dart';
import 'package:etmam/core/widgets/etmam_text_field.dart';
import 'package:etmam/core/widgets/etmam_toast.dart';
import 'package:etmam/features/auth/presentation/widgets/avatar_picker.dart';
import 'package:etmam/features/profile/presentation/cubit/verification_cubits.dart';
import 'package:etmam/features/profile/presentation/widgets/settings_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

/// ST05-0 · توثيق الحساب ← بيانات الحساب (بائع / مشتري، تمويل).
/// نفس حقول إنشاء الحساب القديمة (فيجما 58:57) بعد ما صار التسجيل برقم الجوال بس.
/// بترجع حالة التوثيق بعد الإرسال.
class CompleteProfilePage extends StatefulWidget {
  const CompleteProfilePage({super.key});

  @override
  State<CompleteProfilePage> createState() => _CompleteProfilePageState();
}

class _CompleteProfilePageState extends State<CompleteProfilePage> {
  static const int _bioLimit = 200;

  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _bioController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _bioController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final l10n = context.l10n;
    final cubit = context.read<CompleteProfileCubit>();
    FocusScope.of(context).unfocus();
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final verification = await cubit.submit(fullName: _nameController.text, bio: _bioController.text);
    if (!mounted) return;
    if (verification == null) {
      context.showSnack(cubit.state.errorMessage ?? l10n.genericError, isError: true);
      return;
    }
    unawaited(HapticFeedback.lightImpact());
    showEtmamToast(context, title: l10n.changesSaved, subtitle: l10n.profileDetailsSavedBody);
    context.pop(verification);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocBuilder<CompleteProfileCubit, CompleteProfileState>(
      builder: (context, state) {
        final cubit = context.read<CompleteProfileCubit>();
        return Form(
          key: _formKey,
          child: SettingsScaffold(
            title: l10n.stepProfileTitle,
            bottomBar: EtmamPillButton(label: l10n.saveAndContinue, isLoading: state.submitting, onPressed: _submit),
            children: [
              AvatarPicker(
                imagePath: state.avatarPath,
                title: state.avatarPath == null ? l10n.addPhoto : l10n.changePhoto,
                hint: l10n.photoHint,
                onTap: () => unawaited(cubit.pickAvatar()),
              ),
              const SizedBox(height: 16),
              SettingsCard(
                children: [
                  EtmamTextField(
                    label: l10n.fullName,
                    controller: _nameController,
                    hint: l10n.fullNameHint,
                    iconAsset: AppIcons.user,
                    textInputAction: TextInputAction.next,
                    autofillHints: const [AutofillHints.name],
                    validator: Validators.fullName,
                  ),
                  const SizedBox(height: 14),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: EtmamDropdownField<Country>(
                          label: l10n.country,
                          value: state.country,
                          hint: l10n.selectCountry,
                          items: Country.values,
                          itemLabel: (country) => country.nameAr,
                          onChanged: (country) {
                            if (country != null) cubit.selectCountry(country);
                          },
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: EtmamDropdownField<String>(
                          label: l10n.city,
                          value: state.city,
                          hint: l10n.choose,
                          items: state.country.cities,
                          itemLabel: (city) => city,
                          onChanged: cubit.selectCity,
                          validator: Validators.requiredSelection(l10n.cityRequired),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  EtmamTextField(
                    label: l10n.bio,
                    controller: _bioController,
                    hint: l10n.bioHint,
                    maxLines: 3,
                    maxLength: _bioLimit,
                  ),
                ],
              ),
              const SizedBox(height: 14),
              EtmamNoteBox(l10n.profileDetailsNote),
            ],
          ),
        );
      },
    );
  }
}
