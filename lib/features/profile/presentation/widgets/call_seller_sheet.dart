import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/utils/phone_formatter.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:etmam/core/widgets/etmam_action_sheet.dart';
import 'package:etmam/features/profile/domain/entities/seller_profile.dart';
import 'package:etmam/features/profile/presentation/seller_ui.dart';
import 'package:etmam/features/profile/presentation/widgets/seller_common.dart';
import 'package:flutter/material.dart';

/// شو اختار من شيت الاتصال.
enum CallSheetAction { call, copy }

/// SP08 · شيت «الاتصال بالبائع»: الرقم الكبير مع مفتاح الدولة، اتصل الآن، ونسخ الرقم.
class CallSellerSheet extends StatelessWidget {
  const CallSellerSheet({required this.profile, super.key});

  final SellerProfile profile;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final (code, local) = _split(profile.phone);

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        EtmamSheetHeader(title: l10n.callSellerTitle),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SellerAvatar(url: profile.avatarUrl, size: 48),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(profile.name, style: AppTextStyles.title.copyWith(fontSize: 15, color: AppColors.ink)),
                const SizedBox(height: 2),
                Text(l10n.usuallyReplies(profile.trust.responseLabel(l10n)), style: SellerText.muted),
              ],
            ),
          ],
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
          decoration: BoxDecoration(color: AppColors.lavender, borderRadius: BorderRadius.circular(18)),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (code != null) ...[
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(10)),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(code.flag, style: const TextStyle(fontSize: 14)),
                      const SizedBox(width: 6),
                      Text(
                        code.dialCode,
                        textDirection: TextDirection.ltr,
                        style: AppTextStyles.title.copyWith(color: AppColors.primary),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
              ],
              Flexible(
                child: Text(
                  local,
                  textDirection: TextDirection.ltr,
                  style: AppTextStyles.h1.copyWith(
                    fontSize: 24,
                    fontWeight: FontWeight.w800,
                    color: AppColors.ink,
                    height: 1.2,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: _PillAction(
                label: l10n.callNow,
                icon: AppIcons.phone,
                filled: true,
                onTap: () => Navigator.of(context).pop(CallSheetAction.call),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _PillAction(
                label: l10n.copyNumber,
                filled: false,
                onTap: () => Navigator.of(context).pop(CallSheetAction.copy),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Text(l10n.noPrepaymentWarning, textAlign: TextAlign.center, style: SellerText.mutedSmall),
      ],
    );
  }

  /// «+966551234567» ← (السعودية، «55 123 4567»).
  static (Country?, String) _split(String phone) {
    final formatted = PhoneFormatter.display(phone);
    for (final country in Country.values) {
      if (formatted.startsWith('${country.dialCode} ')) {
        return (country, formatted.substring(country.dialCode.length + 1));
      }
    }
    return (null, formatted);
  }
}

class _PillAction extends StatelessWidget {
  const _PillAction({required this.label, required this.filled, required this.onTap, this.icon});

  final String label;
  final String? icon;
  final bool filled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = filled ? AppColors.white : AppColors.primary;
    return Material(
      color: filled ? AppColors.verifiedBadge : AppColors.white,
      shape: StadiumBorder(side: filled ? BorderSide.none : const BorderSide(color: AppColors.borderInput, width: 1.2)),
      child: InkWell(
        onTap: onTap,
        customBorder: const StadiumBorder(),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 15),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (icon != null) ...[AppIcon(icon!, size: 18, color: color), const SizedBox(width: 8)],
              Text(label, style: AppTextStyles.title.copyWith(fontSize: 15, color: color)),
            ],
          ),
        ),
      ),
    );
  }
}
