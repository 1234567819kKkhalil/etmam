import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:flutter/material.dart';

/// كرت نوع الحساب (ستايل 2 · فيجما 834:6886).
/// المختار: خلفية #F9F5FF، إطار متدرّج 2، ظل، ومربع أيقونة متدرّج.
class AccountTypeCard extends StatelessWidget {
  const AccountTypeCard({
    required this.title,
    required this.description,
    required this.iconAsset,
    required this.selected,
    required this.onTap,
    super.key,
    this.badge,
  });

  final String title;
  final String description;
  final String iconAsset;
  final bool selected;
  final VoidCallback onTap;
  final String? badge;

  static const _duration = Duration(milliseconds: 200);
  static const Color _selectedFill = Color(0xFFF9F5FF);
  static const Color _radioBorder = Color(0xFFD1CCE0);

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      label: '$title، $description',
      child: GestureDetector(
        onTap: onTap,
        // الإطار المتدرّج = حاوية متدرّجة + حاوية داخلية بمسافة 2
        child: AnimatedContainer(
          duration: _duration,
          curve: Curves.easeOut,
          padding: EdgeInsets.all(selected ? 2 : 1),
          decoration: BoxDecoration(
            gradient: selected ? AppColors.primaryGradient : null,
            color: selected ? null : AppColors.borderSubtle,
            borderRadius: BorderRadius.circular(22),
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withValues(alpha: selected ? 0.16 : 0.05),
                blurRadius: selected ? 30 : 18,
                offset: Offset(0, selected ? 14 : 6),
              ),
            ],
          ),
          child: AnimatedContainer(
            duration: _duration,
            // فيجما: 18 أفقي و20 عمودي جوا الإطار (المختار إطاره 2 والعادي 1)
            padding: const EdgeInsetsDirectional.symmetric(horizontal: 18, vertical: 20),
            decoration: BoxDecoration(
              color: selected ? _selectedFill : AppColors.white,
              borderRadius: BorderRadius.circular(selected ? 20 : 21),
            ),
            child: Row(
              children: [
                AnimatedContainer(
                  duration: _duration,
                  width: 52,
                  height: 52,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    gradient: selected ? AppColors.primaryGradient : null,
                    color: selected ? null : AppColors.primarySoft,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: selected
                        ? [
                            BoxShadow(
                              color: AppColors.primary.withValues(alpha: 0.30),
                              blurRadius: 14,
                              offset: const Offset(0, 6),
                            ),
                          ]
                        : null,
                  ),
                  child: AppIcon(iconAsset, color: selected ? AppColors.white : AppColors.primary),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        spacing: 8,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Text(title, style: AppTextStyles.cardTitle),
                          if (badge != null)
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                              decoration: BoxDecoration(
                                color: AppColors.secondary.withValues(alpha: 0.12),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                badge!,
                                style: AppTextStyles.tiny.copyWith(
                                  color: AppColors.secondary,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        description,
                        style: AppTextStyles.captionMedium.copyWith(color: AppColors.textMuted),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 14),
                _Radio(selected: selected),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Radio extends StatelessWidget {
  const _Radio({required this.selected});

  final bool selected;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: AccountTypeCard._duration,
      width: 24,
      height: 24,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: selected ? AppColors.primaryGradient : null,
        border: selected ? null : Border.all(color: AccountTypeCard._radioBorder, width: 2),
      ),
      child: AnimatedScale(
        scale: selected ? 1 : 0,
        duration: AccountTypeCard._duration,
        curve: Curves.easeOutBack,
        child: const AppIcon(AppIcons.check, size: 13, color: AppColors.white),
      ),
    );
  }
}
