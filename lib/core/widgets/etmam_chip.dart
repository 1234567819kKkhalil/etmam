import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

/// زر اختيار صغير (الصفة، نوع المورد، القنوات، مناطق التغطية...).
class EtmamChip extends StatelessWidget {
  const EtmamChip({required this.label, required this.onTap, super.key, this.selected = false});

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
          decoration: BoxDecoration(
            gradient: selected ? AppColors.primaryGradient : null,
            color: selected ? null : AppColors.surfaceSoft,
            borderRadius: BorderRadius.circular(14),
            border: selected ? null : Border.all(color: AppColors.borderSubtle),
          ),
          child: Text(
            label,
            style: AppTextStyles.captionMedium.copyWith(
              fontSize: 12.5,
              fontWeight: FontWeight.w700,
              color: selected ? AppColors.white : AppColors.textPrimary,
            ),
          ),
        ),
      ),
    );
  }
}

/// مجموعة أزرار اختيار (واحد أو أكثر حسب [onToggle] بالـ Cubit).
class EtmamChoiceChips<T> extends StatelessWidget {
  const EtmamChoiceChips({
    required this.options,
    required this.selected,
    required this.labelOf,
    required this.onToggle,
    super.key,
    this.trailing,
  });

  final List<T> options;
  final Set<T> selected;
  final String Function(T option) labelOf;
  final ValueChanged<T> onToggle;

  /// زر إضافي بالآخر (مثلاً «+ المزيد»).
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final option in options)
          EtmamChip(
            label: labelOf(option),
            selected: selected.contains(option),
            onTap: () => onToggle(option),
          ),
        ?trailing,
      ],
    );
  }
}
