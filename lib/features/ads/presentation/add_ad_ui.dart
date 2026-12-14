import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/constants/cities.dart';
import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/core/l10n/generated/app_localizations.dart';
import 'package:etmam/features/ads/domain/entities/ad_draft.dart';
import 'package:etmam/features/ads/domain/entities/ad_form_spec.dart';
import 'package:etmam/features/ads/presentation/cubit/add_ad_form_cubit.dart';
import 'package:etmam/features/projects/domain/entities/project_category.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// نصوص وأيقونات «أضف إعلانك» اللي بتمشي مع الـ enums.
abstract final class AddAdLabels {
  /// أقسام شبكة «اختر القسم» الرئيسية بنفس ترتيب فيجما AD03 (زايد «السيارات»).
  static List<ProjectCategory> get categories => ProjectCategory.saleFilter;

  /// اسم القسم بصيغة المفرد («مطعم»، «صالون كوافير نساء»).
  static String category(AppLocalizations l10n, ProjectCategory category) =>
      l10n.addAdCategoryName(category.apiValue);

  /// السيارات وأقسامها الفرعية ما إلها cat_*.svg: بتاخد أيقونة السيارة.
  static String categoryIcon(ProjectCategory category) => switch (category) {
    ProjectCategory.cars || ProjectCategory.distinctivePlates || ProjectCategory.carWash => AppIcons.car,
    ProjectCategory.electronics => AppIcons.smartphone,
    ProjectCategory.animals => AppIcons.heart,
    _ => AppIcons.category(category.apiValue),
  };

  static String rentType(AppLocalizations l10n, RentPropertyType type) => l10n.addAdRentType(type.apiValue);

  static String rentTypeIcon(RentPropertyType type) => switch (type) {
    RentPropertyType.apartment || RentPropertyType.villa || RentPropertyType.room => AppIcons.home,
    RentPropertyType.land => AppIcons.mapPin,
    RentPropertyType.chalet => AppIcons.category(ProjectCategory.chalet.apiValue),
    RentPropertyType.shop => AppIcons.store,
  };

  static List<String> cities(Country country) => country.cities;

  static String auctionDuration(AppLocalizations l10n, AuctionDuration duration) => switch (duration) {
    AuctionDuration.day => l10n.addAdDuration24h,
    AuctionDuration.threeDays => l10n.addAdDurationDays(3),
    AuctionDuration.week => l10n.addAdDurationDays(7),
    AuctionDuration.twoWeeks => l10n.addAdDurationDays(14),
  };

  static String ownership(AppLocalizations l10n, PropertyOwnership ownership) => switch (ownership) {
    PropertyOwnership.owned => l10n.addAdOwned,
    PropertyOwnership.leased => l10n.addAdLeased,
    PropertyOwnership.leaseExpired => l10n.addAdLeaseExpired,
  };

  static String license(AppLocalizations l10n, String key) => l10n.addAdLicense(key);

  static String rentPeriod(AppLocalizations l10n, RentPeriod period) => l10n.addAdRentPeriod(period.apiValue);

  static String periodPriceLabel(AppLocalizations l10n, RentPeriod period) =>
      l10n.addAdPeriodPrice(periodUnit(l10n, period));

  static String periodUnit(AppLocalizations l10n, RentPeriod period) => l10n.addAdPeriodUnit(period.apiValue);
}

/// بيعيد بناء الويدجت بس لما الجزء اللي بيهمّه من حالة الشاشة يتغيّر.
extension AddAdSelect on BuildContext {
  T selectAddAd<T>(T Function(AddAdFormState state) selector) =>
      select<AddAdFormCubit, T>((cubit) => selector(cubit.state));
}
