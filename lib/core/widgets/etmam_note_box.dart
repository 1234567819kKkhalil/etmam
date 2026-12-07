import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

enum EtmamNoteTone {
  /// بنفسجي فاتح بعرض كامل (باقي البيانات بنطلبها بعدين، بنراجع التوثيق خلال 24 ساعة...).
  primary,

  /// برتقالي فاتح على قد النص («الرمز بيوصلك برسالة نصية على نفس الرقم»).
  secondary,
}

/// صندوق ملاحظة صغير تحت الحقول.
class EtmamNoteBox extends StatelessWidget {
  const EtmamNoteBox(this.text, {super.key, this.tone = EtmamNoteTone.primary});

  final String text;
  final EtmamNoteTone tone;

  @override
  Widget build(BuildContext context) {
    return switch (tone) {
      EtmamNoteTone.primary => Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: AppColors.primary.withValues(alpha: 0.06),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Text(text, style: AppTextStyles.tinyMedium),
      ),
      EtmamNoteTone.secondary => Align(
        alignment: AlignmentDirectional.centerStart,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(color: AppColors.secondarySoft, borderRadius: BorderRadius.circular(14)),
          child: Text(text, style: AppTextStyles.caption.copyWith(color: AppColors.textPrimary)),
        ),
      ),
    };
  }
}
