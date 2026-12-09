import 'dart:async';

import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/router/app_routes.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:etmam/core/widgets/dashed_border.dart';
import 'package:etmam/core/widgets/etmam_image.dart';
import 'package:etmam/core/widgets/etmam_pill_button.dart';
import 'package:etmam/core/widgets/etmam_text_field.dart';
import 'package:etmam/features/profile/domain/entities/account.dart';
import 'package:etmam/features/profile/presentation/cubit/verification_cubits.dart';
import 'package:etmam/features/profile/presentation/widgets/settings_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

/// ST05-1 · رفع الهوية / الإقامة (خطوة 2 من 3).
class IdentityUploadPage extends StatefulWidget {
  const IdentityUploadPage({super.key});

  @override
  State<IdentityUploadPage> createState() => _IdentityUploadPageState();
}

class _IdentityUploadPageState extends State<IdentityUploadPage> {
  static const int _idLength = 10;

  final _formKey = GlobalKey<FormState>();
  final _number = TextEditingController();

  @override
  void dispose() {
    _number.dispose();
    super.dispose();
  }

  Future<void> _continue() async {
    FocusScope.of(context).unfocus();
    final l10n = context.l10n;
    final cubit = context.read<IdentityUploadCubit>();
    if (!(_formKey.currentState?.validate() ?? false)) return;
    if (!cubit.state.bothSides) {
      context.showSnack(l10n.uploadBothSides, isError: true);
      return;
    }
    final ok = await cubit.submit(_number.text);
    if (!mounted) return;
    if (!ok) {
      context.showSnack(cubit.state.errorMessage ?? l10n.genericError, isError: true);
      return;
    }
    unawaited(HapticFeedback.lightImpact());
    context.pushReplacement(AppRoutes.selfie);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocBuilder<IdentityUploadCubit, IdentityUploadState>(
      builder: (context, state) {
        final cubit = context.read<IdentityUploadCubit>();
        final residency = state.type == IdentityType.residency;
        return Form(
          key: _formKey,
          child: SettingsScaffold(
            title: l10n.stepIdentityTitle,
            bottomBar: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                EtmamPillButton(label: l10n.continueToSelfie, isLoading: state.submitting, onPressed: _continue),
                const SizedBox(height: 10),
                const _EncryptedNote(),
              ],
            ),
            children: [
              Center(child: _StepBadge(label: l10n.verifyStepOf(2, 3))),
              const SizedBox(height: 14),
              _TypeTabs(type: state.type, onChanged: cubit.setType),
              const SizedBox(height: 16),
              EtmamTextField(
                label: residency ? l10n.residencyNumber : l10n.idNumber,
                controller: _number,
                hint: l10n.idNumberHint,
                keyboardType: TextInputType.number,
                textDirection: TextDirection.ltr,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                maxLength: _idLength,
                validator: (value) => (value ?? '').length == _idLength ? null : l10n.idNumberInvalid,
              ),
              const SizedBox(height: 16),
              _SideCard(
                title: l10n.idFront,
                path: state.frontPath,
                onCamera: () => unawaited(cubit.pick(front: true, fromCamera: true)),
                onGallery: () => unawaited(cubit.pick(front: true, fromCamera: false)),
                onRemove: () => cubit.remove(front: true),
              ),
              const SizedBox(height: 14),
              _SideCard(
                title: l10n.idBack,
                path: state.backPath,
                onCamera: () => unawaited(cubit.pick(front: false, fromCamera: true)),
                onGallery: () => unawaited(cubit.pick(front: false, fromCamera: false)),
                onRemove: () => cubit.remove(front: false),
              ),
              const SizedBox(height: 14),
              SettingsCard(
                children: [
                  for (final (index, tip) in [l10n.idTipCorners, l10n.idTipGlare, l10n.idTipValid].indexed) ...[
                    if (index > 0) const SizedBox(height: 8),
                    Row(
                      children: [
                        const AppIcon(AppIcons.check, size: 15, color: AppColors.primary),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(tip, style: AppTextStyles.caption.copyWith(color: AppColors.ink)),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

/// «خطوة 2 من 3».
class _StepBadge extends StatelessWidget {
  const _StepBadge({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      decoration: BoxDecoration(color: AppColors.lilac, borderRadius: BorderRadius.circular(999)),
      child: Text(
        label,
        style: AppTextStyles.tiny.copyWith(fontWeight: FontWeight.w800, color: AppColors.primary),
      ),
    );
  }
}

/// «هوية وطنية / إقامة».
class _TypeTabs extends StatelessWidget {
  const _TypeTabs({required this.type, required this.onChanged});

  final IdentityType type;
  final ValueChanged<IdentityType> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(16)),
      child: Row(
        children: [
          for (final (value, label) in [
            (IdentityType.nationalId, l10n.nationalId),
            (IdentityType.residency, l10n.residency),
          ])
            Expanded(
              child: GestureDetector(
                onTap: () => onChanged(value),
                behavior: HitTestBehavior.opaque,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 220),
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    gradient: value == type ? AppColors.bubbleGradient : null,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    label,
                    style: AppTextStyles.bodySm.copyWith(
                      fontWeight: value == type ? FontWeight.w700 : FontWeight.w500,
                      color: value == type ? AppColors.white : AppColors.textMuted,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// وجه الهوية: مرفوع (معاينة + إعادة التصوير / حذف)، أو مربع منقّط للرفع.
class _SideCard extends StatelessWidget {
  const _SideCard({
    required this.title,
    required this.path,
    required this.onCamera,
    required this.onGallery,
    required this.onRemove,
  });

  final String title;
  final String? path;
  final VoidCallback onCamera;
  final VoidCallback onGallery;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final path = this.path;
    final header = Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: AppTextStyles.bodyMd.copyWith(fontWeight: FontWeight.w700, color: AppColors.ink),
          ),
        ),
        if (path != null)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
            decoration: BoxDecoration(color: AppColors.lilac, borderRadius: BorderRadius.circular(999)),
            child: Text(
              l10n.uploaded,
              style: AppTextStyles.tiny.copyWith(fontWeight: FontWeight.w700, color: AppColors.primary),
            ),
          ),
      ],
    );

    if (path != null) {
      return Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppColors.primary.withValues(alpha: 0.35), width: 1.4),
        ),
        child: Column(
          children: [
            header,
            const SizedBox(height: 12),
            ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: AspectRatio(aspectRatio: 1.75, child: EtmamImage(path, placeholderIcon: AppIcons.idCard)),
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextButton(
                  onPressed: onCamera,
                  child: Text(
                    l10n.retake,
                    style: AppTextStyles.bodySm.copyWith(fontWeight: FontWeight.w700, color: AppColors.primary),
                  ),
                ),
                const SizedBox(width: 12),
                TextButton(
                  onPressed: onRemove,
                  child: Text(
                    l10n.deleteAction2,
                    style: AppTextStyles.bodySm.copyWith(fontWeight: FontWeight.w700, color: AppColors.expired),
                  ),
                ),
              ],
            ),
          ],
        ),
      );
    }

    return DashedBorder(
      color: AppColors.primary.withValues(alpha: 0.45),
      radius: 20,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.lavender.withValues(alpha: 0.6),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          children: [
            header,
            const SizedBox(height: 12),
            Container(
              width: 54,
              height: 54,
              alignment: Alignment.center,
              decoration: const BoxDecoration(color: AppColors.white, shape: BoxShape.circle),
              child: const AppIcon(AppIcons.camera, size: 22, color: AppColors.primary),
            ),
            const SizedBox(height: 10),
            Text(
              l10n.captureSide(title),
              textAlign: TextAlign.center,
              style: AppTextStyles.bodySm.copyWith(fontWeight: FontWeight.w700, color: AppColors.primary),
            ),
            const SizedBox(height: 4),
            Text(l10n.imageRules, style: AppTextStyles.tinyMedium.copyWith(color: AppColors.textMuted)),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _SmallButton(label: l10n.openCamera, filled: true, onTap: onCamera),
                const SizedBox(width: 8),
                _SmallButton(label: l10n.fromGallery, filled: false, onTap: onGallery),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _SmallButton extends StatelessWidget {
  const _SmallButton({required this.label, required this.filled, required this.onTap});

  final String label;
  final bool filled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(12);
    return Material(
      color: filled ? AppColors.primary : AppColors.white,
      shape: RoundedRectangleBorder(
        borderRadius: radius,
        side: filled ? BorderSide.none : const BorderSide(color: AppColors.divider),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: radius,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: Text(
            label,
            style: AppTextStyles.caption.copyWith(
              fontWeight: FontWeight.w700,
              color: filled ? AppColors.white : AppColors.ink,
            ),
          ),
        ),
      ),
    );
  }
}

/// «بياناتك مشفّرة ومش رح تنعرض لحدا».
class _EncryptedNote extends StatelessWidget {
  const _EncryptedNote();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const AppIcon(AppIcons.shield, size: 13, color: AppColors.textMuted),
        const SizedBox(width: 4),
        Text(context.l10n.dataEncrypted, style: AppTextStyles.tinyMedium.copyWith(color: AppColors.textMuted)),
      ],
    );
  }
}
