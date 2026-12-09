import 'dart:async';

import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// البوتم نفيجيشن (فيجما Bottom bar): الرئيسية، صفقاتي، ➕، الرسائل، حسابي.
/// التاب المختار بيطلع لفوق شوي وبيبين تحته شريط بنفسجي صغير.
class EtmamBottomBar extends StatelessWidget {
  const EtmamBottomBar({
    required this.currentIndex,
    required this.onTabSelected,
    required this.onAdd,
    super.key,
    this.unreadMessages = 0,
  });

  /// ترتيب الفروع بالراوتر: 0 الرئيسية، 1 صفقاتي، 2 الرسائل، 3 حسابي.
  final int currentIndex;
  final ValueChanged<int> onTabSelected;
  final VoidCallback onAdd;
  final int unreadMessages;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    void select(int index) {
      unawaited(HapticFeedback.selectionClick());
      onTabSelected(index);
    }

    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.white,
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.06), blurRadius: 16, offset: const Offset(0, -4)),
        ],
      ),
      child: SafeArea(
        top: false,
        minimum: const EdgeInsets.only(bottom: 8),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(22, 8, 22, 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _Tab(icon: AppIcons.home, label: l10n.home, selected: currentIndex == 0, onTap: () => select(0)),
              _Tab(icon: AppIcons.list, label: l10n.myDeals, selected: currentIndex == 1, onTap: () => select(1)),
              _AddButton(label: l10n.addYourListing, onTap: onAdd),
              _Tab(
                icon: AppIcons.chat,
                label: l10n.messages,
                selected: currentIndex == 2,
                badge: unreadMessages,
                onTap: () => select(2),
              ),
              _Tab(icon: AppIcons.user, label: l10n.profile, selected: currentIndex == 3, onTap: () => select(3)),
            ],
          ),
        ),
      ),
    );
  }
}

class _Tab extends StatelessWidget {
  const _Tab({required this.icon, required this.label, required this.selected, required this.onTap, this.badge = 0});

  final String icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;
  final int badge;

  static const Duration _duration = Duration(milliseconds: 250);

  @override
  Widget build(BuildContext context) {
    final color = selected ? AppColors.primary : AppColors.textTertiary;

    return Semantics(
      button: true,
      selected: selected,
      label: badge > 0 ? '$label، $badge' : label,
      excludeSemantics: true,
      child: InkResponse(
        onTap: onTap,
        radius: 32,
        child: SizedBox(
          width: 58,
          height: 52,
          child: Stack(
            alignment: Alignment.topCenter,
            children: [
              AnimatedPositioned(
                duration: _duration,
                curve: Curves.easeOutCubic,
                top: selected ? 4 : 7,
                child: Column(
                  children: [
                    Stack(
                      clipBehavior: Clip.none,
                      children: [
                        AppIcon(icon, size: 22, color: color),
                        if (badge > 0)
                          PositionedDirectional(
                            top: -6,
                            end: -6,
                            child: Container(
                              constraints: const BoxConstraints(minWidth: 16),
                              height: 16,
                              padding: const EdgeInsets.symmetric(horizontal: 4),
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: AppColors.secondary,
                                borderRadius: BorderRadius.circular(999),
                                border: Border.all(color: AppColors.white, width: 1.5),
                              ),
                              child: Text(
                                badge > 9 ? '9+' : '$badge',
                                style: AppTextStyles.tiny.copyWith(
                                  fontSize: 9,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.white,
                                  height: 1,
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    AnimatedDefaultTextStyle(
                      duration: _duration,
                      style: AppTextStyles.tiny.copyWith(fontSize: 10, color: color, height: 1.2),
                      child: Text(label),
                    ),
                  ],
                ),
              ),
              AnimatedPositioned(
                duration: _duration,
                curve: Curves.easeOutCubic,
                bottom: selected ? 3 : 0,
                child: AnimatedContainer(
                  duration: _duration,
                  width: selected ? 16 : 0,
                  height: 3,
                  decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(2)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// الزر البنفسجي بالنص (52، زوايا 18، ظل).
class _AddButton extends StatelessWidget {
  const _AddButton({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: label,
      excludeSemantics: true,
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(color: AppColors.primary.withValues(alpha: 0.30), blurRadius: 16, offset: const Offset(0, 8)),
          ],
        ),
        child: Material(
          color: AppColors.primary,
          borderRadius: BorderRadius.circular(18),
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(18),
            child: const SizedBox.square(
              dimension: 52,
              child: Center(child: AppIcon(AppIcons.plus, color: AppColors.white)),
            ),
          ),
        ),
      ),
    );
  }
}
