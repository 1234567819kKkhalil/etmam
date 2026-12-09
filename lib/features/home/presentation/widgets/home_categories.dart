import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/l10n/generated/app_localizations.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:flutter/material.dart';

/// أقسام الرئيسية بترتيب فيجما (عمودين، وآخر تنين بعرض كامل وعليهم «جديد»).
enum HomeCategory {
  salesProjects(AppIcons.store),
  privateProjects(AppIcons.shield),
  rentals(AppIcons.building),
  liveAuctions(AppIcons.gavel),
  financing(AppIcons.coins),
  sold(AppIcons.handshake),
  agencies(AppIcons.handshake, isNew: true),
  saudiIndustries(AppIcons.factory, isNew: true);

  HomeCategory(this.icon, {this.isNew = false});

  final String icon;

  /// الأقسام الجديدة بتاخد عرض كامل وعليها شارة «جديد».
  final bool isNew;

  String title(AppLocalizations l10n) => switch (this) {
    salesProjects => l10n.categorySales,
    privateProjects => l10n.categoryPrivate,
    rentals => l10n.categoryRentals,
    liveAuctions => l10n.categoryAuctions,
    financing => l10n.categoryFinance,
    sold => l10n.categorySold,
    agencies => l10n.categoryAgencies,
    saudiIndustries => l10n.categorySaudiIndustries,
  };

  String subtitle(AppLocalizations l10n) => switch (this) {
    salesProjects => l10n.categorySalesHint,
    privateProjects => l10n.categoryPrivateHint,
    rentals => l10n.categoryRentalsHint,
    liveAuctions => l10n.categoryAuctionsHint,
    financing => l10n.categoryFinancingHint,
    sold => l10n.categorySoldHint,
    agencies => l10n.categoryAgenciesHint,
    saudiIndustries => l10n.categorySaudiIndustriesHint,
  };
}

class HomeCategories extends StatelessWidget {
  const HomeCategories({required this.onTap, super.key});

  final ValueChanged<HomeCategory> onTap;

  static const double _gap = 8;

  @override
  Widget build(BuildContext context) {
    final half = HomeCategory.values.where((c) => !c.isNew).toList();
    final wide = HomeCategory.values.where((c) => c.isNew).toList();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: [
          for (var i = 0; i < half.length; i += 2) ...[
            Row(
              children: [
                Expanded(
                  child: _CategoryTile(category: half[i], onTap: onTap),
                ),
                const SizedBox(width: _gap),
                Expanded(
                  child: _CategoryTile(category: half[i + 1], onTap: onTap),
                ),
              ],
            ),
            const SizedBox(height: _gap),
          ],
          for (final category in wide) ...[
            _CategoryTile(category: category, onTap: onTap),
            if (category != wide.last) const SizedBox(height: _gap),
          ],
        ],
      ),
    );
  }
}

class _CategoryTile extends StatelessWidget {
  const _CategoryTile({required this.category, required this.onTap});

  final HomeCategory category;
  final ValueChanged<HomeCategory> onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    // «تم البيع» أيقونته على خلفية بنفسجي أغمق شوي (مثل فيجما)
    final iconBg = category == HomeCategory.sold
        ? AppColors.primaryVivid.withValues(alpha: 0.12)
        : AppColors.primarySoft;

    return Material(
      color: AppColors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: AppColors.borderCard),
      ),
      child: InkWell(
        onTap: () => onTap(category),
        borderRadius: BorderRadius.circular(16),
        child: SizedBox(
          height: 58,
          child: Padding(
            padding: const EdgeInsetsDirectional.only(start: 10, end: 8),
            child: Row(
              children: [
                Container(
                  width: 34,
                  height: 34,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(color: iconBg, borderRadius: BorderRadius.circular(12)),
                  child: AppIcon(category.icon, size: 22, color: AppColors.primary),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        category.title(l10n),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.tiny.copyWith(fontSize: 11.5, height: 1.2),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        category.subtitle(l10n),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.tiny.copyWith(fontSize: 10, color: AppColors.textTertiary, height: 1.2),
                      ),
                    ],
                  ),
                ),
                if (category.isNew) const NewTag(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// شارة «جديد» البرتقالية.
class NewTag extends StatelessWidget {
  const NewTag({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(color: AppColors.secondary, borderRadius: BorderRadius.circular(10)),
      child: Text(
        context.l10n.newTag,
        style: AppTextStyles.tiny.copyWith(
          fontSize: 10,
          fontWeight: FontWeight.w700,
          color: AppColors.white,
          height: 1.2,
        ),
      ),
    );
  }
}
