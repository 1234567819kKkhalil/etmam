import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/core/l10n/generated/app_localizations.dart';
import 'package:etmam/features/agencies/domain/entities/agency.dart';
import 'package:etmam/features/agencies/domain/entities/distributor.dart';
import 'package:etmam/features/agencies/domain/entities/trade_category.dart';

extension TradeCategoryLabel on TradeCategory {
  /// «منتجات الأطفال»، «المواد الغذائية الأساسية (التموينات)».
  String label(AppLocalizations l10n) => l10n.tradeCategory(apiValue);
}

extension AgencyTypeLabel on AgencyType {
  String label(AppLocalizations l10n) => switch (this) {
    AgencyType.exclusive => l10n.agencyExclusive,
    AgencyType.nonExclusive => l10n.agencyNonExclusive,
  };
}

extension DistributionTypeLabel on DistributionType {
  /// «موزّع جملة»، «موزّع تجزئة / تغطية مباشرة».
  String label(AppLocalizations l10n) => l10n.distributionType(apiValue);
}

/// «الرياض · السعودية».
String tradeLocation(String city, Country country) => city.isEmpty ? country.nameAr : '$city · ${country.nameAr}';
