import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

/// شرايط الخطوات تحت عنوان الهيدر البنفسجي (رمز التحقق، نسيت كلمة المرور):
/// اللي خلصت بيضا، الحالية برتقالية، والجاية شفافة. التغيير بينزلق بنعومة.
class EtmamStepsBar extends StatelessWidget {
  const EtmamStepsBar({required this.labels, required this.current, super.key});

  final List<String> labels;

  /// رقم الخطوة الحالية (من 0).
  final int current;

  static const Duration _duration = Duration(milliseconds: 300);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (var i = 0; i < labels.length; i++) ...[
          if (i > 0) const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AnimatedContainer(
                  duration: _duration,
                  curve: Curves.easeOut,
                  height: 4,
                  decoration: BoxDecoration(
                    color: switch (i.compareTo(current)) {
                      < 0 => AppColors.white,
                      0 => AppColors.secondary,
                      _ => AppColors.white.withValues(alpha: 0.22),
                    },
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(height: 8),
                // فيجما: التسمية على بداية الشريط (يمين)
                AnimatedDefaultTextStyle(
                  duration: _duration,
                  style: AppTextStyles.tiny.copyWith(
                    color: i > current ? AppColors.white.withValues(alpha: 0.55) : AppColors.white,
                  ),
                  child: Text(labels[i]),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}
