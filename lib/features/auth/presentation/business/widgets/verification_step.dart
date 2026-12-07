import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/di/injection.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/services/media_picker.dart';
import 'package:etmam/core/widgets/etmam_field_shell.dart';
import 'package:etmam/core/widgets/etmam_note_box.dart';
import 'package:etmam/core/widgets/etmam_section_header.dart';
import 'package:etmam/core/widgets/etmam_terms_checkbox.dart';
import 'package:etmam/core/widgets/etmam_text_field.dart';
import 'package:etmam/core/widgets/etmam_upload_box.dart';
import 'package:etmam/features/auth/presentation/business/business_flow_config.dart';
import 'package:etmam/features/auth/presentation/business/business_form_controllers.dart';
import 'package:etmam/features/auth/presentation/business/cubit/business_register_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// آخر خطوة: بيانات التوثيق (فيجما A04). إجبارية للوكالة، اختيارية للباقي.
class VerificationStep extends StatelessWidget {
  const VerificationStep({required this.number, required this.controllers, super.key});

  final int number;
  final BusinessFormControllers controllers;

  Future<void> _pickFile(BuildContext context) async {
    final cubit = context.read<BusinessRegisterCubit>();
    final tooLarge = context.l10n.fileTooLarge;
    final messenger = ScaffoldMessenger.of(context);
    final file = await getIt<MediaPicker>().pickDocument();
    if (file == null) return;
    if (file.sizeBytes > MediaPicker.maxDocumentBytes) {
      messenger.showSnackBar(SnackBar(content: Text(tooLarge)));
      return;
    }
    cubit.setCrFile(file);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.read<BusinessRegisterCubit>();
    final config = cubit.config;
    final state = context.watch<BusinessRegisterCubit>().state;
    final required = config.verificationRequired;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        EtmamSectionHeader(
          number: number,
          title: config.sectionTitle(BusinessStep.verification, l10n),
          subtitle: config.sectionSubtitle(BusinessStep.verification, l10n),
        ),
        const SizedBox(height: 14),
        EtmamTextField(
          label: l10n.crNumber,
          controller: controllers.crNumber,
          hint: l10n.crNumberHint,
          iconAsset: AppIcons.file,
          keyboardType: TextInputType.number,
          textDirection: TextDirection.ltr,
          textAlign: TextAlign.right,
          inputFormatters: [FilteringTextInputFormatter.allow(RegExp('[0-9 ]')), LengthLimitingTextInputFormatter(14)],
          validator: required
              ? (value) => (value == null || value.replaceAll(' ', '').length < 5) ? l10n.crNumberRequired : null
              : null,
        ),
        const SizedBox(height: 14),
        EtmamFieldShell(
          label: config.crFileLabel(l10n),
          helper: l10n.crFileHint,
          validate: () => required && state.crFile == null ? l10n.crFileRequired : null,
          builder: ({required hasError}) => AnimatedSwitcher(
            duration: const Duration(milliseconds: 250),
            child: state.crFile == null
                ? EtmamUploadBox(
                    key: const ValueKey('upload'),
                    title: l10n.uploadCrFile,
                    subtitle: l10n.crFileHint,
                    iconAsset: AppIcons.file,
                    hasError: hasError,
                    onTap: () => _pickFile(context),
                  )
                : EtmamFileCard(
                    key: ValueKey(state.crFile!.path),
                    name: state.crFile!.name,
                    meta: l10n.fileUploadedMeta(state.crFile!.extension, state.crFile!.sizeLabel),
                    onRemove: () => cubit.setCrFile(null),
                  ),
          ),
        ),
        const SizedBox(height: 6),
        EtmamTermsCheckbox(
          value: state.acceptedTerms,
          onChanged: (accepted) => cubit.setTermsAccepted(accepted: accepted),
        ),
        const SizedBox(height: 6),
        EtmamNoteBox(config.reviewNote(l10n)),
      ],
    );
  }
}
