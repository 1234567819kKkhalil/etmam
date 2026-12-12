import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/l10n/generated/app_localizations.dart';
import 'package:etmam/core/session/session_manager.dart';
import 'package:etmam/features/auth/domain/entities/account_type.dart';

/// شكل كل نوع حساب بالواجهة (الأيقونة والنصوص). الـ domain ما بيعرف عنهم إشي.
extension AccountTypeUi on AccountType {
  String get icon => switch (this) {
    AccountType.sellerBuyer => AppIcons.handshake,
    AccountType.financier => AppIcons.briefcase,
    AccountType.visitor => AppIcons.search,
    AccountType.business => AppIcons.truck,
    AccountType.saudiFactory => AppIcons.factory,
  };

  String title(AppLocalizations l10n) => switch (this) {
    AccountType.sellerBuyer => l10n.accountTypeSellerBuyer,
    AccountType.financier => l10n.accountTypeFinancier,
    AccountType.visitor => l10n.accountTypeVisitor,
    AccountType.business => l10n.accountTypeBusiness,
    AccountType.saudiFactory => l10n.accountTypeSaudiFactory,
  };

  String description(AppLocalizations l10n) => switch (this) {
    AccountType.sellerBuyer => l10n.accountTypeSellerBuyerDesc,
    AccountType.financier => l10n.accountTypeFinancierDesc,
    AccountType.visitor => l10n.accountTypeVisitorDesc,
    AccountType.business => l10n.accountTypeBusinessDesc,
    AccountType.saudiFactory => l10n.accountTypeSaudiFactoryDesc,
  };

  bool get isRecommended => this == AccountType.sellerBuyer;

  /// عنوان شاشة التسجيل برقم الجوال («إنشاء حساب»، «إنشاء حساب وكالة»...).
  String registerTitle(AppLocalizations l10n, BusinessKind? kind) => switch (kind) {
    BusinessKind.agency => l10n.businessTitleAgency,
    BusinessKind.distributor => l10n.businessTitleDistributor,
    BusinessKind.products => l10n.businessTitleProducts,
    BusinessKind.factory => l10n.businessTitleFactory,
    null => l10n.registerTitle,
  };
}

extension BusinessKindUi on BusinessKind {
  String get icon => switch (this) {
    BusinessKind.agency => AppIcons.handshake,
    BusinessKind.distributor => AppIcons.truck,
    BusinessKind.products => AppIcons.store,
    BusinessKind.factory => AppIcons.factory,
  };

  String title(AppLocalizations l10n) => switch (this) {
    BusinessKind.agency => l10n.kindAgency,
    BusinessKind.distributor => l10n.kindDistributor,
    BusinessKind.products => l10n.kindProducts,
    BusinessKind.factory => l10n.accountTypeSaudiFactory,
  };

  String description(AppLocalizations l10n) => switch (this) {
    BusinessKind.agency => l10n.kindAgencyDesc,
    BusinessKind.distributor => l10n.kindDistributorDesc,
    BusinessKind.products => l10n.kindProductsDesc,
    BusinessKind.factory => l10n.accountTypeSaudiFactoryDesc,
  };
}

/// الحساب التجاري المسجّل (وكالة، موزّع، منتجات، مصنع) أو null للمشتري والبائع.
extension BusinessSession on SessionManager {
  BusinessKind? get businessAccount => switch (businessKind) {
    final String kind => BusinessKind.fromApi(kind),
    null => null,
  };
}
