import 'package:etmam/core/di/injection.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/services/media_picker.dart';
import 'package:etmam/core/widgets/etmam_field_shell.dart';
import 'package:etmam/core/widgets/etmam_upload_box.dart';
import 'package:etmam/features/profile/presentation/business_profile/business_flow_config.dart';
import 'package:etmam/features/profile/presentation/business_profile/cubit/business_profile_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// رفع شعار الشركة (إجباري للوكالة والموزّع، اختياري للمنتجات والمصنع).
class LogoField extends StatelessWidget {
  const LogoField({required this.config, required this.logo, super.key});

  final BusinessFlowConfig config;
  final PickedFile? logo;

  Future<void> _pick(BuildContext context) async {
    final cubit = context.read<BusinessProfileCubit>();
    final file = await getIt<MediaPicker>().pickImage();
    if (file != null) cubit.setLogo(file);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return EtmamFieldShell(
      label: config.logoLabel(l10n),
      validate: () => config.logoRequired && logo == null ? l10n.logoRequired : null,
      builder: ({required hasError}) => EtmamUploadBox(
        title: logo == null ? config.logoTitle(l10n) : l10n.logoUploaded,
        subtitle: logo == null ? config.logoHint(l10n) : l10n.tapToChange,
        imagePath: logo?.path,
        hasError: hasError && logo == null,
        onTap: () => _pick(context),
      ),
    );
  }
}
