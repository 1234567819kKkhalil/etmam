import 'package:etmam/core/l10n/generated/app_localizations.dart';
import 'package:etmam/core/utils/arabic_date.dart';
import 'package:etmam/core/utils/phone_formatter.dart';
import 'package:etmam/features/financing/domain/entities/financier.dart';

/// نصوص الممول بالواجهة (الشارات وصفوف معلومات الملف).
extension FinancierLabels on Financier {
  /// شارة الكرت: الأفراد حسب الجهة («بنك»/«شركة»)، والشركات «شركات».
  String tagLabel(AppLocalizations l10n) {
    if (isCompany) return l10n.financingTagCompanies;
    return switch (channel) {
      FinancingChannel.bank => l10n.financingViaBank,
      FinancingChannel.company => l10n.financingViaCompany,
      null => l10n.financingIndividual,
    };
  }

  /// «الرياض وجدة، السعودية».
  String get location => [if (cities.isNotEmpty) cities.join(' و'), country.nameAr].join('، ');

  /// صفوف كرت المعلومات بالترتيب (F03 للأفراد، F04 للشركات). الفاضي ما بيطلع.
  List<(String, String)> infoRows(AppLocalizations l10n) => [
    (l10n.financingTypeLabel, isCompany ? l10n.companyFinancing : l10n.individualFinancing),
    if (!isCompany) ...[
      if (channel != null) (l10n.financesVia, tagLabel(l10n)),
      if (employer != null) (l10n.employer, employer!),
    ] else ...[
      if (companySizes != null) (l10n.companySizes, companySizes!),
      if (licensedBy != null) (l10n.license, licensedBy!),
    ],
    (l10n.phoneNumber, PhoneFormatter.display(phone)),
    (l10n.cityAndCountry, location),
    (l10n.adDate, ArabicDate.long(postedAt)),
  ];
}
