import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/l10n/generated/app_localizations.dart';
import 'package:etmam/features/projects/domain/entities/project_category.dart';
import 'package:etmam/features/projects/domain/entities/project_details.dart';
import 'package:etmam/features/projects/domain/entities/projects_query.dart';
import 'package:intl/intl.dart' show NumberFormat;

extension ProjectCategoryLabels on ProjectCategory {
  /// اسم القسم بالفلتر («صالونات كوافير»، «معاهد صحية وعلاج طبيعي»).
  String label(AppLocalizations l10n) => l10n.projectCategory(apiValue);

  /// الاسم القصير على الكرت وبهيدر التفاصيل («كوافير نساء»، «معاهد صحية»).
  String shortLabel(AppLocalizations l10n) => l10n.projectCategoryShort(apiValue);

  /// صورة بتعبّر عن القسم (بشبكة «اختر القسم» وبكبسولات الفلتر).
  String get image => switch (this) {
    ProjectCategory.restaurant => DemoImages.restaurantChain,
    ProjectCategory.cafe => DemoImages.coffee,
    ProjectCategory.womenSalon => DemoImages.salonWomen,
    ProjectCategory.menSalon => DemoImages.barber,
    ProjectCategory.company => CategoryImages.company,
    ProjectCategory.factory => DemoImages.factory,
    ProjectCategory.shop => DemoImages.store,
    ProjectCategory.jewelry => DemoImages.jewelry,
    ProjectCategory.chalet => DemoImages.chalet,
    ProjectCategory.project => CategoryImages.project,
    ProjectCategory.bakery => CategoryImages.bakery,
    ProjectCategory.kitchen => DemoImages.kitchen,
    ProjectCategory.centralKitchen => CategoryImages.centralKitchen,
    ProjectCategory.platform => CategoryImages.platform,
    ProjectCategory.gym => DemoImages.pilates,
    ProjectCategory.flowers => CategoryImages.flowers,
    ProjectCategory.perfumes => DemoImages.perfumeShop,
    ProjectCategory.office => DemoImages.office,
    ProjectCategory.clinic => CategoryImages.clinic,
    ProjectCategory.license => CategoryImages.license,
    ProjectCategory.juice => CategoryImages.juice,
    ProjectCategory.vacantShop => CategoryImages.vacantShop,
    ProjectCategory.clothes => CategoryImages.clothes,
    ProjectCategory.grocery => CategoryImages.grocery,
    ProjectCategory.sweets => DemoImages.sweets,
    ProjectCategory.carWash => CategoryImages.carWash,
    ProjectCategory.contracting => CategoryImages.contracting,
    ProjectCategory.carpentry => CategoryImages.carpentry,
    ProjectCategory.healthInstitute => CategoryImages.healthInstitute,
    ProjectCategory.produce => CategoryImages.produce,
    ProjectCategory.refreshments => CategoryImages.refreshments,
    ProjectCategory.electronics => CategoryImages.electronics,
    ProjectCategory.animals => CategoryImages.animals,
    ProjectCategory.cars => DemoImages.landCruiser,
    ProjectCategory.distinctivePlates => CategoryImages.distinctivePlates,
    ProjectCategory.other => CategoryImages.other,
  };
}

extension ProjectSortLabel on ProjectSort {
  String label(AppLocalizations l10n) => switch (this) {
    ProjectSort.newest => l10n.sortNewest,
    ProjectSort.priceLow => l10n.sortPriceLow,
    ProjectSort.priceHigh => l10n.sortPriceHigh,
    ProjectSort.mostViewed => l10n.sortMostViewed,
    ProjectSort.endingSoon => l10n.sortEndingSoon,
  };
}

extension ProjectStageLabel on ProjectStage {
  String label(AppLocalizations l10n) => switch (this) {
    ProjectStage.stopped => l10n.stageStopped,
    ProjectStage.partial => l10n.stagePartial,
    ProjectStage.operating => l10n.stageOperating,
  };
}

extension ProjectDocumentLabel on ProjectDocument {
  /// «PDF · 1.2 MB» / «صورة · 640 KB» / «Excel · 420 KB».
  String meta(AppLocalizations l10n) {
    final type = switch (this.type) {
      DocumentType.pdf => 'PDF',
      DocumentType.image => l10n.documentImage,
      DocumentType.excel => 'Excel',
    };
    final size = sizeKb >= 1024 ? '${(sizeKb / 1024).toStringAsFixed(1)} MB' : '$sizeKb KB';
    return '$type · $size';
  }
}

/// أرقام بفواصل إنجليزية مثل فيجما («1,240»).
abstract final class ProjectNumbers {
  static final NumberFormat _format = NumberFormat.decimalPattern('en');

  static String format(num value) => _format.format(value);
}

extension ProjectFilterSummary on ProjectsFilter {
  /// «كل الأنواع» / «مطاعم» / «3 أقسام».
  String categoriesLabel(AppLocalizations l10n) {
    if (allCategories) return l10n.allTypes;
    if (categories.length == 1) return categories.first.label(l10n);
    return l10n.projectsSectionsCount(categories.length);
  }
}
