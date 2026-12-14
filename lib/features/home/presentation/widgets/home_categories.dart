import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/l10n/generated/app_localizations.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/widgets/etmam_fade_up_in.dart';
import 'package:etmam/core/widgets/etmam_pressable.dart';
import 'package:etmam/features/projects/domain/entities/project_category.dart';
import 'package:flutter/material.dart';

/// أقسام الرئيسية بترتيب فيجما (عمودين)، بعدها صف السلع (سيارات، إلكترونيات، حيوانات)،
/// وآخر تنين بعرض كامل وعليهم «جديد». كل قسم إله صورة خليجية كبيرة بتعبّر عنه.
enum HomeCategory {
  salesProjects(CategoryImages.homeSale),
  privateProjects(CategoryImages.homePrivateProjects),
  rentals(CategoryImages.homeRent),
  liveAuctions(CategoryImages.homeLiveAuctions),
  financing(CategoryImages.homeFinancing),
  sold(CategoryImages.homeSold),
  cars(DemoImages.landCruiser, goods: ProjectCategory.cars),
  electronics(CategoryImages.electronics, goods: ProjectCategory.electronics),
  animals(CategoryImages.animals, goods: ProjectCategory.animals),
  agencies(CategoryImages.homeAgencies, isNew: true),
  saudiIndustries(CategoryImages.homeIndustries, isNew: true);

  HomeCategory(this.image, {this.isNew = false, this.goods});

  final String image;

  /// الأقسام الجديدة بتاخد عرض كامل وعليها شارة «جديد».
  final bool isNew;

  /// أقسام السلع: بتفتح «البيع والتقبيل» على هاد القسم.
  final ProjectCategory? goods;

  String title(AppLocalizations l10n) => switch (this) {
    salesProjects => l10n.categorySales,
    privateProjects => l10n.categoryPrivate,
    rentals => l10n.categoryRentals,
    liveAuctions => l10n.categoryAuctions,
    financing => l10n.categoryFinance,
    sold => l10n.categorySold,
    cars || electronics || animals => l10n.projectCategoryShort(goods!.apiValue),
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
    cars => l10n.categoryCarsHint,
    electronics => l10n.categoryElectronicsHint,
    animals => l10n.categoryAnimalsHint,
    agencies => l10n.categoryAgenciesHint,
    saudiIndustries => l10n.categorySaudiIndustriesHint,
  };
}

class HomeCategories extends StatelessWidget {
  const HomeCategories({required this.onTap, super.key});

  final ValueChanged<HomeCategory> onTap;

  static const double _gap = 10;

  @override
  Widget build(BuildContext context) {
    final half = HomeCategory.values.where((c) => !c.isNew && c.goods == null).toList();
    final goods = HomeCategory.values.where((c) => c.goods != null).toList();
    final wide = HomeCategory.values.where((c) => c.isNew).toList();
    var index = 0;
    // كل مربع بيدخل ورا اللي قبله بشوي (أنيميشن دخول متتابع)
    Widget staggered(Widget child) => EtmamFadeUpIn(delay: Duration(milliseconds: 40 * index++), child: child);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          for (var i = 0; i < half.length; i += 2) ...[
            Row(
              children: [
                Expanded(child: staggered(_CategoryCard(category: half[i], onTap: onTap))),
                const SizedBox(width: _gap),
                Expanded(child: staggered(_CategoryCard(category: half[i + 1], onTap: onTap))),
              ],
            ),
            const SizedBox(height: _gap),
          ],
          Row(
            children: [
              for (final category in goods) ...[
                Expanded(child: staggered(_CategoryCard(category: category, onTap: onTap, compact: true))),
                if (category != goods.last) const SizedBox(width: _gap),
              ],
            ],
          ),
          const SizedBox(height: _gap),
          for (final category in wide) ...[
            staggered(_WideCategoryTile(category: category, onTap: onTap)),
            if (category != wide.last) const SizedBox(height: _gap),
          ],
        ],
      ),
    );
  }
}

/// كرت قسم: صورة كبيرة فوق (عرض الكرت) والاسم تحتها. [compact] لصف السلع (3 بالصف، بدون الوصف).
class _CategoryCard extends StatelessWidget {
  const _CategoryCard({required this.category, required this.onTap, this.compact = false});

  final HomeCategory category;
  final ValueChanged<HomeCategory> onTap;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return EtmamPressable(
      onTap: () => onTap(category),
      child: Container(
        padding: const EdgeInsets.all(5),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: AppColors.borderCard),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: Image.asset(category.image, height: compact ? 78 : 96, fit: BoxFit.cover, cacheWidth: 360),
            ),
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(5, 7, 5, compact ? 3 : 4),
              child: Column(
                crossAxisAlignment: compact ? CrossAxisAlignment.center : CrossAxisAlignment.start,
                children: [
                  Text(
                    category.title(l10n),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.tiny.copyWith(fontSize: 12.5, fontWeight: FontWeight.w700, height: 1.2),
                  ),
                  if (!compact) ...[
                    const SizedBox(height: 3),
                    Text(
                      category.subtitle(l10n),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.tiny.copyWith(fontSize: 10.5, color: AppColors.textTertiary, height: 1.2),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// الأقسام الجديدة بعرض كامل: صورة 72 على اليمين والاسم والوصف وشارة «جديد».
class _WideCategoryTile extends StatelessWidget {
  const _WideCategoryTile({required this.category, required this.onTap});

  final HomeCategory category;
  final ValueChanged<HomeCategory> onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return EtmamPressable(
      onTap: () => onTap(category),
      child: Container(
        height: 84,
        padding: const EdgeInsetsDirectional.only(start: 6, end: 12),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: AppColors.borderCard),
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: Image.asset(category.image, width: 72, height: 72, fit: BoxFit.cover, cacheWidth: 216),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    category.title(l10n),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.tiny.copyWith(fontSize: 13, fontWeight: FontWeight.w700, height: 1.2),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    category.subtitle(l10n),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.tiny.copyWith(fontSize: 10.5, color: AppColors.textTertiary, height: 1.2),
                  ),
                ],
              ),
            ),
            const NewTag(),
          ],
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
        style: AppTextStyles.tiny.copyWith(fontSize: 10, fontWeight: FontWeight.w700, color: AppColors.white, height: 1.2),
      ),
    );
  }
}
