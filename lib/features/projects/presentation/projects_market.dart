import 'package:etmam/core/l10n/generated/app_localizations.dart';
import 'package:etmam/core/router/app_routes.dart';
import 'package:etmam/features/projects/domain/entities/project_category.dart';
import 'package:etmam/features/projects/domain/entities/projects_query.dart';
import 'package:etmam/features/projects/presentation/widgets/project_labels.dart';

/// الأسواق اللي بتستعمل نفس شاشات القائمة والفلتر: البيع والتقبيل، السوم المباشر،
/// المشاريع الخاصة، وتم البيع. كل سوق إله عناوينه وأقسامه وترتيبه، والشاشات نفسها ما بتتغيّر.
enum ProjectsMarket {
  sale,
  auction,
  privateDeal,
  sold;

  String title(AppLocalizations l10n) => switch (this) {
    sale => l10n.categorySales,
    auction => l10n.auctionsTitle,
    privateDeal => l10n.privateProjectsTitle,
    sold => l10n.soldTitle,
  };

  /// «1,248 مشروع» / «86 سوم شغّال».
  String count(AppLocalizations l10n, int count) => switch (this) {
    sale => l10n.projectsCount(count, ProjectNumbers.format(count)),
    auction => l10n.auctionsCount(count, ProjectNumbers.format(count)),
    privateDeal => l10n.privateProjectsCount(count, ProjectNumbers.format(count)),
    sold => l10n.soldCount(count, ProjectNumbers.format(count)),
  };

  /// زر الفلتر: «عرض 248 مشروع» / «عرض 86 سوم».
  String showCount(AppLocalizations l10n, int count) => switch (this) {
    sale => l10n.showProjectsCount(count, ProjectNumbers.format(count)),
    auction => l10n.showAuctionsCount(count, ProjectNumbers.format(count)),
    privateDeal => l10n.showPrivateCount(count, ProjectNumbers.format(count)),
    sold => l10n.showSoldCount(count, ProjectNumbers.format(count)),
  };

  /// «كل الأنواع» بالبيع و«كل الأقسام» بالسوم.
  String allCategories(AppLocalizations l10n) => switch (this) {
    sale || privateDeal || sold => l10n.allTypes,
    auction => l10n.allSections,
  };

  String filterTitle(AppLocalizations l10n) => switch (this) {
    sale => l10n.filterTitle,
    auction => l10n.auctionsFilterTitle,
    privateDeal => l10n.privateFilterTitle,
    sold => l10n.soldFilterTitle,
  };

  String filterSubtitle(AppLocalizations l10n) => switch (this) {
    sale || privateDeal || sold => l10n.filterSubtitle,
    auction => l10n.auctionsFilterSubtitle,
  };

  String emptyTitle(AppLocalizations l10n) => switch (this) {
    sale || privateDeal || sold => l10n.noProjectsTitle,
    auction => l10n.noAuctionsTitle,
  };

  List<ProjectCategory> get categories => switch (this) {
    sale || privateDeal || sold => ProjectCategory.saleFilter,
    auction => ProjectCategory.auctionFilter,
  };

  List<ProjectSort> get sorts => switch (this) {
    sale || privateDeal || sold => const [
      ProjectSort.newest,
      ProjectSort.priceLow,
      ProjectSort.priceHigh,
      ProjectSort.mostViewed,
    ],
    auction => const [ProjectSort.endingSoon, ProjectSort.newest, ProjectSort.priceLow, ProjectSort.priceHigh],
  };

  ProjectSort get defaultSort => sorts.first;

  /// مفتاح «ينتهي قريباً» بالفلتر.
  bool get hasEndingSoon => this == auction;

  String details(String id) => switch (this) {
    sale => AppRoutes.projectDetails(id),
    auction => AppRoutes.auctionDetails(id),
    privateDeal => AppRoutes.privateProjectDetails(id),
    sold => AppRoutes.soldProjectDetails(id),
  };
}

/// اللي بينبعت لشاشة الفلتر: السوق والفلتر الحالي.
typedef ProjectsFilterArgs = ({ProjectsMarket market, ProjectsFilter filter});

/// من شاشة البحث بالرئيسية لقائمة المشاريع: الفلتر وكلمة البحث.
typedef ProjectsSearchArgs = ({ProjectsFilter filter, String search});
