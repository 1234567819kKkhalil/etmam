import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/utils/password_rules.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:flutter/material.dart';

/// شروط كلمة المرور تحت الحقول: كل شرط بيتعلّم ✓ برتقالي لحظة ما يتحقق.
class PasswordRulesList extends StatelessWidget {
  const PasswordRulesList({required this.rules, super.key});

  final PasswordRules rules;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final items = [
      (l10n.passwordRuleLength, rules.hasMinLength),
      (l10n.passwordRuleUpperDigit, rules.hasUpperAndDigit),
      (l10n.passwordRuleMatch, rules.matches),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final (index, (label, met)) in items.indexed) ...[
          if (index > 0) const SizedBox(height: 8),
          _RuleRow(label: label, met: met),
        ],
      ],
    );
  }
}

class _RuleRow extends StatelessWidget {
  const _RuleRow({required this.label, required this.met});

  final String label;
  final bool met;

  static const Duration _duration = Duration(milliseconds: 200);

  @override
  Widget build(BuildContext context) {
    return Semantics(
      checked: met,
      label: label,
      excludeSemantics: true,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          AnimatedContainer(
            duration: _duration,
            curve: Curves.easeOut,
            width: 16,
            height: 16,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: met ? AppColors.secondary : AppColors.surfaceSunken,
              shape: BoxShape.circle,
            ),
            child: AnimatedScale(
              scale: met ? 1 : 0,
              duration: _duration,
              curve: Curves.easeOutBack,
              child: const AppIcon(AppIcons.check, size: 9, color: AppColors.white),
            ),
          ),
          const SizedBox(width: 8),
          AnimatedDefaultTextStyle(
            duration: _duration,
            style: AppTextStyles.caption.copyWith(color: met ? AppColors.textPrimary : AppColors.textTertiary),
            child: Text(label),
          ),
        ],
      ),
    );
  }
}
