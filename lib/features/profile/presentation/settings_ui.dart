import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/core/l10n/generated/app_localizations.dart';
import 'package:etmam/core/session/session_manager.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/features/profile/domain/entities/account.dart';
import 'package:etmam/features/profile/domain/entities/support.dart';
import 'package:flutter/painting.dart';

/// شيب حالة (البلاغ، التوثيق).
typedef SettingsChip = ({String label, Color background, Color ink, String? icon});

abstract final class SettingsLabels {
  /// رقم الإصدار تحت بحسابي.
  static const String version = '1.0.0';

  /// «+966 55…» بصف رقم الجوال.
  static String phoneShort(String phone) {
    for (final country in Country.values) {
      if (!phone.startsWith(country.dialCode)) continue;
      final local = phone.substring(country.dialCode.length);
      return '${country.dialCode} ${local.substring(0, local.length < 2 ? local.length : 2)}…';
    }
    return phone;
  }

  static String language(AppLocalizations l10n, String code) => code == 'en' ? l10n.englishName : l10n.arabicName;

  /// الدولة من بداية الرقم الدولي (للحقل).
  static Country countryOf(String phone) =>
      Country.values.firstWhere((country) => phone.startsWith(country.dialCode), orElse: () => Country.saudi);
}

extension AccountVerificationUi on AccountVerification {
  /// «غير موثّق»، «قيد المراجعة»، «موثّق».
  String label(AppLocalizations l10n) {
    if (isVerified) return l10n.verifiedShort;
    if (isPending) return l10n.verificationPending;
    return l10n.notVerified;
  }
}

extension AppearanceModeUi on AppearanceMode {
  String label(AppLocalizations l10n) => switch (this) {
    AppearanceMode.light => l10n.themeLight,
    AppearanceMode.dark => l10n.themeDark,
    AppearanceMode.system => l10n.themeSystem,
  };

  String get icon => switch (this) {
    AppearanceMode.light => AppIcons.sun,
    AppearanceMode.dark => AppIcons.moon,
    AppearanceMode.system => AppIcons.contrast,
  };
}

extension FaqTopicUi on FaqTopic {
  String label(AppLocalizations l10n) => switch (this) {
    FaqTopic.auction => l10n.faqAuction,
    FaqTopic.contact => l10n.faqContact,
    FaqTopic.security => l10n.faqSecurity,
    FaqTopic.account => l10n.faqAccount,
    FaqTopic.buying => l10n.faqBuying,
  };
}

extension ReportStatusUi on ReportStatus {
  SettingsChip chip(AppLocalizations l10n) => switch (this) {
    ReportStatus.review => (
      label: l10n.reportStatusReview,
      background: AppColors.expiredSoft,
      ink: AppColors.expired,
      icon: AppIcons.clock,
    ),
    ReportStatus.resolved => (
      label: l10n.reportStatusResolved,
      background: AppColors.lilac,
      ink: AppColors.primary,
      icon: AppIcons.check,
    ),
    ReportStatus.rejected => (
      label: l10n.reportStatusRejected,
      background: AppColors.expiredSoft,
      ink: AppColors.expired,
      icon: AppIcons.x,
    ),
  };
}

extension ReportsFilterUi on ReportsFilter {
  String label(AppLocalizations l10n) => switch (this) {
    ReportsFilter.all => l10n.reportFilterAll,
    ReportsFilter.review => l10n.reportStatusReview,
    ReportsFilter.resolved => l10n.reportStatusResolved,
    ReportsFilter.rejected => l10n.reportStatusRejected,
  };
}

extension MyReportUi on MyReport {
  String get icon => switch (subject) {
    ReportSubject.chat => AppIcons.message,
    ReportSubject.listing => AppIcons.file,
    ReportSubject.seller => AppIcons.shield,
  };

  /// «بلاغ عن إعلان · مطعم شاورما للبيع».
  String title(AppLocalizations l10n) => switch (subject) {
    ReportSubject.chat => l10n.reportAboutChat(targetName),
    ReportSubject.listing => l10n.reportAboutListing(targetName),
    ReportSubject.seller => l10n.reportAboutSeller(targetName),
  };

  String typeLabel(AppLocalizations l10n) => switch (subject) {
    ReportSubject.chat => l10n.reportTypeChat,
    ReportSubject.listing => l10n.reportTypeListing,
    ReportSubject.seller => l10n.reportTypeSeller,
  };

  /// «إعلان رقم ET-10482 · السبب: معلومات مضللة».
  String reasonLine(AppLocalizations l10n) {
    final number = listingNumber;
    return number == null ? l10n.reportReasonLine(reason) : l10n.reportListingLine(number, reason);
  }
}
