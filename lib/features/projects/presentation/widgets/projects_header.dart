import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_sizes.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:etmam/features/financing/presentation/widgets/financing_header.dart';
import 'package:flutter/material.dart';

/// هيدر SP01 / SM01 البنفسجي: رجوع، «مشاريع البيع والتقبيل»، العدد والأقسام، البحث وزر «فلتر» البرتقالي.
class ProjectsHeader extends StatelessWidget {
  const ProjectsHeader({
    required this.title,
    required this.subtitle,
    required this.searchController,
    required this.onSearchChanged,
    required this.onFilterTap,
    required this.activeFilters,
    super.key,
  });

  /// «مشاريع البيع والتقبيل» / «السوم المباشر».
  final String title;

  /// «1,248 مشروع · كل الأنواع».
  final String subtitle;
  final TextEditingController searchController;
  final ValueChanged<String> onSearchChanged;
  final VoidCallback onFilterTap;

  /// عدد الفلاتر المفعّلة (بيطلع رقم صغير على زر «فلتر»).
  final int activeFilters;

  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.paddingOf(context).top;

    return Container(
      padding: EdgeInsets.fromLTRB(AppSizes.screenPadding, top + 4, AppSizes.screenPadding, 22),
      decoration: const BoxDecoration(
        color: AppColors.primaryDeep,
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(28)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const HeaderBackButton(),
              const SizedBox(width: 12),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: AppTextStyles.h2.copyWith(color: AppColors.white, height: 1.2)),
                      const SizedBox(height: 4),
                      AnimatedSwitcher(
                        duration: const Duration(milliseconds: 220),
                        child: Text(
                          subtitle,
                          key: ValueKey(subtitle),
                          style: AppTextStyles.caption.copyWith(color: AppColors.white, height: 1.2),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 26),
          Row(
            children: [
              Expanded(
                child: _SearchField(controller: searchController, onChanged: onSearchChanged),
              ),
              const SizedBox(width: 8),
              _FilterButton(onTap: onFilterTap, active: activeFilters),
            ],
          ),
        ],
      ),
    );
  }
}

class _SearchField extends StatelessWidget {
  const _SearchField({required this.controller, required this.onChanged});

  final TextEditingController controller;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final style = AppTextStyles.caption.copyWith(fontSize: 12.5, height: 1.2);

    return Container(
      height: 46,
      padding: const EdgeInsetsDirectional.only(start: 14, end: 4),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.borderFaint),
      ),
      child: Row(
        children: [
          const AppIcon(AppIcons.search, size: 22, color: AppColors.textMuted),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              controller: controller,
              onChanged: onChanged,
              textInputAction: TextInputAction.search,
              style: style.copyWith(color: AppColors.ink),
              decoration: InputDecoration(
                hintText: l10n.projectsSearchHint,
                hintStyle: style.copyWith(color: AppColors.textMuted),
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
                  ? const SizedBox(width: 10)
                  : IconButton(
                      tooltip: l10n.clear,
                      visualDensity: VisualDensity.compact,
                      onPressed: () {
                        controller.clear();
                        onChanged('');
                      },
                      icon: const AppIcon(AppIcons.x, size: 14, color: AppColors.textMuted),
                    ),
            ),
          ),
        ],
      ),
    );
  }
}

/// مربع «فلتر» البرتقالي (46). الرقم بالزاوية = كم فلتر شغّال.
class _FilterButton extends StatelessWidget {
  const _FilterButton({required this.onTap, required this.active});

  final VoidCallback onTap;
  final int active;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Semantics(
      button: true,
      label: l10n.filterTitle,
      child: Material(
        color: AppColors.secondary,
        borderRadius: BorderRadius.circular(14),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(14),
          child: SizedBox.square(
            dimension: 46,
            child: Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.center,
              children: [
                Text(
                  l10n.filter,
                  style: AppTextStyles.tiny.copyWith(fontWeight: FontWeight.w700, color: AppColors.white, height: 1.2),
                ),
                PositionedDirectional(
                  top: -5,
                  end: -5,
                  child: AnimatedScale(
                    scale: active > 0 ? 1 : 0,
                    duration: const Duration(milliseconds: 240),
                    curve: Curves.easeOutBack,
                    child: Container(
                      constraints: const BoxConstraints(minWidth: 18),
                      height: 18,
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(9),
                        border: Border.all(color: AppColors.secondary, width: 1.5),
                      ),
                      child: Text(
                        '$active',
                        style: AppTextStyles.tiny.copyWith(
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          color: AppColors.secondaryDeep,
                          height: 1,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
