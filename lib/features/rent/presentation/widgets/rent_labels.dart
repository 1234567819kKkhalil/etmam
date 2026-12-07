import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/core/l10n/generated/app_localizations.dart';
import 'package:etmam/features/rent/domain/entities/rental.dart';

extension RentCategoryLabel on RentCategory {
  /// «شقق»، «فيلا»، «أراضي»...
  String label(AppLocalizations l10n) => l10n.rentCategory(apiValue);
}

extension RentDurationLabels on RentDuration {
  /// «يومي» / «شهري» / «سنوي».
  String label(AppLocalizations l10n) => l10n.rentDuration(apiValue);

  /// «ريال / شهر». الكرت بيكتب اليومي «ليلة» ([nightly]) والتفاصيل «يوم».
  String per(AppLocalizations l10n, Country country, {bool nightly = false}) => l10n.pricePer(
    country.currencyNameAr.split(' ').first,
    l10n.rentUnit(this == RentDuration.daily && nightly ? 'nightly' : apiValue),
  );
}
