import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/constants/business_catalog.dart';
import 'package:etmam/core/di/injection.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/services/media_picker.dart';
import 'package:etmam/core/utils/validators.dart';
import 'package:etmam/core/widgets/etmam_chip.dart';
import 'package:etmam/core/widgets/etmam_field_shell.dart';
import 'package:etmam/core/widgets/etmam_section_header.dart';
import 'package:etmam/core/widgets/etmam_text_field.dart';
import 'package:etmam/features/auth/presentation/widgets/avatar_picker.dart';
import 'package:etmam/features/profile/presentation/business_profile/business_flow_config.dart';
import 'package:etmam/features/profile/presentation/business_profile/business_form_controllers.dart';
import 'package:etmam/features/profile/presentation/business_profile/cubit/business_profile_cubit.dart';
import 'package:etmam/features/profile/presentation/business_profile/cubit/business_profile_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// الخطوة 1: بيانات الممثل / الشخص المسؤول (فيجما A02، بدون الجوال وكلمة المرور: الجوال من التسجيل).
class PersonStep extends StatelessWidget {
  const PersonStep({required this.number, required this.controllers, super.key});

  final int number;
  final BusinessFormControllers controllers;

  Future<void> _pickAvatar(BuildContext context) async {
    final cubit = context.read<BusinessProfileCubit>();
    final file = await getIt<MediaPicker>().pickImage();
    if (file != null) cubit.setAvatar(file.path);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.read<BusinessProfileCubit>();
    final config = cubit.config;
    final state = context.watch<BusinessProfileCubit>().state;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        EtmamSectionHeader(
          number: number,
          title: config.sectionTitle(BusinessStep.person, l10n),
          subtitle: config.sectionSubtitle(BusinessStep.person, l10n),
        ),
        const SizedBox(height: 14),
        if (config.hasAvatar) ...[
          AvatarPicker(
            imagePath: state.avatarPath,
            title: l10n.agencyPhoto,
            hint: l10n.agencyPhotoHint,
            onTap: () => _pickAvatar(context),
          ),
          const SizedBox(height: 14),
        ],
        EtmamTextField(
          label: config.nameLabel(l10n),
          controller: controllers.fullName,
          hint: l10n.fullNameHint,
          helper: config.nameHelper(l10n),
          iconAsset: AppIcons.user,
          textInputAction: TextInputAction.next,
          autofillHints: const [AutofillHints.name],
          validator: Validators.fullName,
        ),
        const SizedBox(height: 14),
        _RoleChips(config: config, state: state),
      ],
    );
  }
}

class _RoleChips extends StatelessWidget {
  const _RoleChips({required this.config, required this.state});

  final BusinessFlowConfig config;
  final BusinessProfileState state;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return EtmamFieldShell(
      label: l10n.jobTitle,
      validate: () => state.roleId == null ? l10n.jobTitleRequired : null,
      child: EtmamChoiceChips<CatalogItem>(
        options: config.roles,
        selected: {?BusinessCatalog.byId(config.roles, state.roleId)},
        labelOf: (role) => role.label,
        onToggle: (role) => context.read<BusinessProfileCubit>().selectRole(role.id),
      ),
    );
  }
}
