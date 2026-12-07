import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

/// «ما وصلك؟ بتقدر تعيد الإرسال بعد 00:42»، وبعد ما يخلص العدّاد بيصير زر إعادة الإرسال.
class OtpResendRow extends StatelessWidget {
  const OtpResendRow({
    required this.secondsLeft,
    required this.countdown,
    required this.canResend,
    required this.onResend,
    super.key,
  });

  final int secondsLeft;
  final String countdown;
  final bool canResend;
  final VoidCallback onResend;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final muted = AppTextStyles.bodySm.copyWith(color: AppColors.textTertiary);

    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 200),
      child: secondsLeft > 0
          ? Row(
              key: const ValueKey('countdown'),
              children: [
                Expanded(child: Text(l10n.otpResendIn, style: muted)),
                Text(
                  countdown,
                  textDirection: TextDirection.ltr,
                  style: AppTextStyles.bodySm.copyWith(color: AppColors.secondary),
                ),
              ],
            )
          : TextButton(
              key: const ValueKey('resend'),
              onPressed: canResend ? onResend : null,
              style: TextButton.styleFrom(padding: EdgeInsets.zero, minimumSize: const Size(0, 36)),
              child: Text(l10n.otpResend, style: AppTextStyles.bodySm.copyWith(color: AppColors.secondary)),
            ),
    );
  }
}
