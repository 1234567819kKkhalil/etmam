import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:flutter/material.dart';

/// حقل البحث (أبيض بإطار) وزر الفلتر البنفسجي (عليه نقطة برتقالية إذا الفلتر شغّال).
class FinancingSearchBar extends StatelessWidget {
  const FinancingSearchBar({
    required this.controller,
    required this.hint,
    required this.onChanged,
    required this.onFilterTap,
    super.key,
    this.filterActive = false,
  });

  final TextEditingController controller;
  final String hint;
  final ValueChanged<String> onChanged;
  final VoidCallback onFilterTap;
  final bool filterActive;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Row(
      children: [
        Expanded(
          child: Container(
            height: 48,
            padding: const EdgeInsetsDirectional.only(start: 14, end: 6),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppColors.borderCard),
            ),
            child: Row(
              children: [
                const AppIcon(AppIcons.search, size: 22, color: AppColors.textTertiary),
                const SizedBox(width: 10),
                Expanded(
                  child: TextField(
                    controller: controller,
                    onChanged: onChanged,
                    textInputAction: TextInputAction.search,
                    style: AppTextStyles.bodySm.copyWith(color: AppColors.textPrimary),
                    decoration: InputDecoration(
                      hintText: hint,
                      hintStyle: AppTextStyles.bodySm.copyWith(color: AppColors.textTertiary),
                      filled: false,
                      isCollapsed: true,
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                    ),
                  ),
                ),
                ListenableBuilder(
                  listenable: controller,
                  builder: (context, _) => AnimatedSwitcher(
                    duration: const Duration(milliseconds: 150),
                    child: controller.text.isEmpty
                        ? const SizedBox(width: 8)
                        : IconButton(
                            tooltip: l10n.clear,
                            visualDensity: VisualDensity.compact,
                            onPressed: () {
                              controller.clear();
                              onChanged('');
                            },
                            icon: const AppIcon(AppIcons.x, size: 14, color: AppColors.textTertiary),
                          ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 8),
        Semantics(
          button: true,
          label: l10n.filterAdvertisers,
          child: Material(
            color: AppColors.primaryDeep,
            borderRadius: BorderRadius.circular(14),
            child: InkWell(
              onTap: onFilterTap,
              borderRadius: BorderRadius.circular(14),
              child: SizedBox.square(
                dimension: 48,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    const AppIcon(AppIcons.sliders, size: 22, color: AppColors.white),
                    PositionedDirectional(
                      top: 9,
                      end: 9,
                      child: AnimatedScale(
                        scale: filterActive ? 1 : 0,
                        duration: const Duration(milliseconds: 220),
                        curve: Curves.easeOutBack,
                        child: Container(
                          width: 9,
                          height: 9,
                          decoration: BoxDecoration(
                            color: AppColors.secondary,
                            shape: BoxShape.circle,
                            border: Border.all(color: AppColors.primaryDeep, width: 1.5),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
