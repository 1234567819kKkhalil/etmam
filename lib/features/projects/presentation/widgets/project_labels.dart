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
