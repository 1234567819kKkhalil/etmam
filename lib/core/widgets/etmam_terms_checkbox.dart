import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:flutter/material.dart';

/// «أوافق على الشروط والأحكام وسياسة الخصوصية» مع مربع صح.
/// جوا Form: إذا مش موافق بيطلع خطأ تحته وقت validate.
class EtmamTermsCheckbox extends StatelessWidget {
  const EtmamTermsCheckbox({required this.value, required this.onChanged, super.key});

  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final base = AppTextStyles.caption.copyWith(color: AppColors.textPrimary, height: 18 / 12);
    final link = base.copyWith(color: AppColors.primary);

    return FormField<void>(
      validator: (_) => value ? null : l10n.termsRequired,
      builder: (state) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Semantics(
            checked: value,
            child: InkWell(
              onTap: () {
                onChanged(!value);
                if (state.hasError) state.validate();
              },
              borderRadius: BorderRadius.circular(8),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 9),
                child: Row(
                  children: [
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 150),
                      width: 22,
                      height: 22,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: value ? AppColors.primary : AppColors.white,
                        borderRadius: BorderRadius.circular(7),
                        border: value
                            ? null
                            : Border.all(color: state.hasError ? AppColors.error : AppColors.borderStrong, width: 1.5),
                      ),
                      child: value ? const AppIcon(AppIcons.check, size: 13, color: AppColors.white) : null,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text.rich(
                        TextSpan(
                          style: base,
                          children: [
                            TextSpan(text: l10n.termsPrefix),
                            TextSpan(text: l10n.termsAndConditions, style: link),
                            TextSpan(text: l10n.termsAnd),
                            TextSpan(text: l10n.privacyPolicy, style: link),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          if (state.hasError)
            Text(state.errorText!, style: AppTextStyles.tiny.copyWith(color: AppColors.error)),
        ],
      ),
    );
  }
}
