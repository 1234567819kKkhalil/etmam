import 'dart:async';

import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/router/app_routes.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:etmam/core/widgets/etmam_pill_button.dart';
import 'package:etmam/features/ads/domain/entities/ad_draft.dart';
import 'package:etmam/features/ads/presentation/add_ad_ui.dart';
import 'package:etmam/features/ads/presentation/widgets/add_ad_form_widgets.dart';
import 'package:etmam/features/projects/domain/entities/project_category.dart';
import 'package:etmam/features/projects/presentation/widgets/filter_widgets.dart';
import 'package:etmam/features/projects/presentation/widgets/project_labels.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// AD03 / AS01 / AP01 · «اختر القسم»: شبكة الأقسام (كل قسم بصورته) مع بحث.
/// القسم اللي إله أقسام فرعية («السيارات» ← «اللوحات المميزة») بيفتح تحت الشبكة اختيار القسم الفرعي.
class AddAdCategoryPage extends StatefulWidget {
  const AddAdCategoryPage({required this.type, super.key});

  final AdType type;

  @override
  State<AddAdCategoryPage> createState() => _AddAdCategoryPageState();
}

class _AddAdCategoryPageState extends State<AddAdCategoryPage> {
  ProjectCategory? _selected;
  String _query = '';

  void _continue() {
    final category = _selected;
    if (category == null) return;
    unawaited(context.push(AppRoutes.addListingForm, extra: AdTarget.project(widget.type, category)));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final query = _query.trim();
    bool matches(ProjectCategory category) =>
        AddAdLabels.category(l10n, category).contains(query) || category.label(l10n).contains(query);
    final categories = [
      for (final category in AddAdLabels.categories) ...[
        if (query.isEmpty || matches(category)) category,
        // البحث بيلاقي الأقسام الفرعية كمان («لوحات»)
        if (query.isNotEmpty) ...category.subcategories.where(matches),
      ],
    ];
    final selected = _selected;
    // «السيارات» أو وحدة من أقسامها الفرعية: بنعرض اختيار القسم الفرعي
    final family = selected?.parent ?? selected;
    return Scaffold(
      backgroundColor: AddAdStyle.background,
      body: Column(
        children: [
          AddAdHeroHeader(
            title: l10n.addAdChooseCategory,
            subtitle: switch (widget.type) {
              AdType.auction => l10n.addAdCategorySubtitleAuction,
              AdType.privateProject => l10n.addAdCategorySubtitlePrivate,
              AdType.sale || AdType.rent => l10n.addAdCategorySubtitleSale,
            },
            step: 2,
            style: AddAdHeroStyle.category,
            bottom: _SearchBox(onChanged: (value) => setState(() => _query = value)),
          ),
          Expanded(
            child: categories.isEmpty
                ? Center(
                    child: Text(
                      l10n.addAdNoCategory,
                      style: AppTextStyles.bodySm.copyWith(color: AppColors.textMuted),
                    ),
                  )
                : GridView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 22, 16, 16),
                    keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      mainAxisSpacing: 10,
                      crossAxisSpacing: 11,
                      mainAxisExtent: 120,
                    ),
                    itemCount: categories.length,
                    itemBuilder: (context, index) {
                      final category = categories[index];
                      return _CategoryTile(
                        label: AddAdLabels.category(l10n, category),
                        image: category.image,
                        selected: category == selected || (category == family && selected != family),
                        onTap: () => setState(() => _selected = category),
                      );
                    },
                  ),
          ),
          if (family != null && family.subcategories.isNotEmpty)
            _SubcategoryPicker(
              parent: family,
              selected: selected!,
              onSelected: (category) => setState(() => _selected = category),
            ),
          Padding(
            padding: EdgeInsets.fromLTRB(16, 10, 16, 12 + MediaQuery.paddingOf(context).bottom),
            child: EtmamPillButton(
              label: selected == null
                  ? l10n.addAdContinue
                  : l10n.addAdContinueWith(AddAdLabels.category(l10n, selected)),
              onPressed: selected == null ? null : _continue,
              labelStyle: AppTextStyles.title.copyWith(fontSize: 15.5, height: 1.2),
            ),
          ),
        ],
      ),
    );
  }
}

class _SearchBox extends StatelessWidget {
  const _SearchBox({required this.onChanged});

  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 46,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [BoxShadow(color: Color(0x1A4A0F8C), offset: Offset(0, 8), blurRadius: 20)],
      ),
      child: TextField(
        onChanged: onChanged,
        style: AppTextStyles.bodySm.copyWith(color: AppColors.ink),
        textInputAction: TextInputAction.search,
        decoration: InputDecoration(
          border: InputBorder.none,
          hintText: context.l10n.addAdSearchCategory,
          hintStyle: AppTextStyles.bodySm.copyWith(color: AppColors.textMuted),
          contentPadding: const EdgeInsets.symmetric(vertical: 14),
          prefixIcon: const Padding(
            padding: EdgeInsetsDirectional.only(start: 14, end: 8),
            child: AppIcon(AppIcons.search, size: 18, color: AppColors.textMuted),
          ),
          prefixIconConstraints: const BoxConstraints(),
        ),
      ),
    );
  }
}

/// القسم الفرعي تحت الشبكة: «كل السيارات» أو «اللوحات المميزة».
class _SubcategoryPicker extends StatelessWidget {
  const _SubcategoryPicker({required this.parent, required this.selected, required this.onSelected});

  final ProjectCategory parent;
  final ProjectCategory selected;
  final ValueChanged<ProjectCategory> onSelected;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final parentName = parent.label(l10n);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 2),
      decoration: const BoxDecoration(
        color: AppColors.white,
        border: Border(top: BorderSide(color: AppColors.borderSubtle)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.addAdSubcategoryTitle(parentName),
            style: AppTextStyles.tiny.copyWith(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.ink),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              CategoryChip(
                label: l10n.addAdSubcategoryAll(parentName),
                image: parent.image,
                selected: selected == parent,
                onTap: () => onSelected(parent),
              ),
              for (final subcategory in parent.subcategories)
                CategoryChip(
                  label: subcategory.label(l10n),
                  image: subcategory.image,
                  selected: selected == subcategory,
                  onTap: () => onSelected(subcategory),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

/// مربع القسم 112×120: صورة القسم 62، والمختار بإطار متدرّج 2.
class _CategoryTile extends StatelessWidget {
  const _CategoryTile({required this.label, required this.image, required this.selected, required this.onTap});

  final String label;
  final String image;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      selected: selected,
      button: true,
      label: label,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.fromLTRB(6, 12, 6, 10),
          decoration: BoxDecoration(
            color: selected ? const Color(0xFFF9F5FF) : AppColors.white,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: selected ? AppColors.primaryGradientStart : AppColors.borderSubtle,
              width: selected ? 2 : 1,
            ),
          ),
          child: Column(
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: 62,
                height: 62,
                padding: const EdgeInsets.all(2),
                decoration: BoxDecoration(
                  color: selected ? null : AppColors.lavender,
                  gradient: selected ? AddAdStyle.gradient : null,
                  borderRadius: BorderRadius.circular(17),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(15),
                  child: Image.asset(image, fit: BoxFit.cover, cacheWidth: 186),
                ),
              ),
              const SizedBox(height: 8),
              Expanded(
                child: Text(
                  label,
                  maxLines: 2,
                  textAlign: TextAlign.center,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.tiny.copyWith(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w700,
                    color: selected ? AppColors.primary : AppColors.ink,
                    height: 1.2,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
