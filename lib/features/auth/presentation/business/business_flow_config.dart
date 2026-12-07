import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/constants/business_catalog.dart';
import 'package:etmam/core/l10n/generated/app_localizations.dart';
import 'package:etmam/features/auth/domain/entities/account_type.dart';

enum BusinessStep { person, company, operations, verification }

/// كل اللي بيختلف بين الوكالة والموزّع والمنتجات والمصنع بمكان واحد.
/// الصفحة والـ Cubit نفسهم للكل، وهاد الكلاس بيقلّهم شو يعرضوا.
class BusinessFlowConfig {
  const BusinessFlowConfig(this.kind);

  final BusinessKind kind;

  bool get _isAgency => kind == BusinessKind.agency;
  bool get _isDistributor => kind == BusinessKind.distributor;
  bool get _isFactory => kind == BusinessKind.factory;
  bool get _isSupplier => kind == BusinessKind.products || _isFactory;

  // ---------- الخطوات ----------

  List<BusinessStep> get steps => _isDistributor
      ? const [BusinessStep.person, BusinessStep.company, BusinessStep.operations, BusinessStep.verification]
      : const [BusinessStep.person, BusinessStep.company, BusinessStep.verification];

  /// الوكالة لازم توثّق، الباقي اختياري مع زر «تخطّي».
  bool get verificationRequired => _isAgency;

  // ---------- الحقول ----------

  bool get hasAvatar => _isAgency;
  bool get hasBrandName => _isAgency;
  bool get hasEstablishedYear => _isDistributor;
  bool get hasCoverage => _isDistributor;
  bool get hasSupplierType => _isSupplier;
  bool get hasShipping => _isSupplier;
  bool get multiSector => _isDistributor;
  bool get usesIndustries => _isFactory;

  /// الشعار إجباري للوكالة والموزّع، واختياري للمنتجات والمصنع.
  bool get logoRequired => _isAgency || _isDistributor;

  /// الموزّع بيرفع الشعار بخطوة القدرة التشغيلية، الباقي بخطوة الشركة.
  BusinessStep get logoStep => _isDistributor ? BusinessStep.operations : BusinessStep.company;

  List<CatalogItem> get roles => switch (kind) {
    BusinessKind.agency => BusinessCatalog.agencyRoles,
    BusinessKind.distributor => BusinessCatalog.distributorRoles,
    BusinessKind.products || BusinessKind.factory => BusinessCatalog.supplierRoles,
  };

  List<CatalogItem> get sectorOptions =>
      usesIndustries ? const [BusinessCatalog.allIndustries, ...BusinessCatalog.industries] : BusinessCatalog.sectors;

  List<CatalogItem> get shippingOptions =>
      _isFactory ? BusinessCatalog.factoryShipping : BusinessCatalog.productsShipping;

  String get companyIcon => AppIcons.building;

  // ---------- النصوص ----------

  String title(AppLocalizations l10n) => switch (kind) {
    BusinessKind.agency => l10n.businessTitleAgency,
    BusinessKind.distributor => l10n.businessTitleDistributor,
    BusinessKind.products => l10n.businessTitleProducts,
    BusinessKind.factory => l10n.businessTitleFactory,
  };

  String stepTitle(BusinessStep step, AppLocalizations l10n) => switch (step) {
    BusinessStep.person => _isAgency ? l10n.stepAgencyPerson : l10n.stepResponsiblePerson,
    BusinessStep.company => switch (kind) {
      BusinessKind.agency => l10n.stepAgencyCompany,
      BusinessKind.distributor => l10n.stepDistributorCompany,
      BusinessKind.products => l10n.stepProductsCompany,
      BusinessKind.factory => l10n.stepFactoryCompany,
    },
    BusinessStep.operations => l10n.stepOperations,
    BusinessStep.verification => verificationRequired ? l10n.stepVerification : l10n.stepVerificationOptional,
  };

  /// عنوان القسم جوا الصفحة (أحياناً أطول من عنوان الخطوة).
  String sectionTitle(BusinessStep step, AppLocalizations l10n) => switch (step) {
    BusinessStep.person => _isAgency ? l10n.sectionAccountData : l10n.stepResponsiblePerson,
    BusinessStep.company => _isDistributor ? l10n.sectionDistributorCompany : stepTitle(step, l10n),
    BusinessStep.operations => l10n.stepOperations,
    BusinessStep.verification => l10n.stepVerification,
  };

  String sectionSubtitle(BusinessStep step, AppLocalizations l10n) => switch (step) {
    BusinessStep.person => switch (kind) {
      BusinessKind.agency => l10n.sectionAgencyPersonSub,
      BusinessKind.distributor => l10n.sectionDistributorPersonSub,
      BusinessKind.products => l10n.sectionProductsPersonSub,
      BusinessKind.factory => l10n.sectionFactoryPersonSub,
    },
    BusinessStep.company => switch (kind) {
      BusinessKind.agency => l10n.sectionAgencyCompanySub,
      BusinessKind.distributor => l10n.sectionDistributorCompanySub,
      BusinessKind.products => l10n.sectionProductsCompanySub,
      BusinessKind.factory => l10n.sectionFactoryCompanySub,
    },
    BusinessStep.operations => l10n.sectionOperationsSub,
    BusinessStep.verification =>
      verificationRequired ? l10n.sectionVerificationAgencySub : l10n.sectionVerificationOptionalSub,
  };

  String nameLabel(AppLocalizations l10n) => _isAgency ? l10n.agencyRepName : l10n.fullName;

  String? nameHelper(AppLocalizations l10n) => _isSupplier ? l10n.personNameHelper : null;

  String phoneLabel(AppLocalizations l10n) => _isAgency ? l10n.phone : l10n.phoneWhatsapp;

  String? phoneHelper(AppLocalizations l10n) => _isAgency ? null : l10n.phoneOtpHelper;

  String companyNameLabel(AppLocalizations l10n) => switch (kind) {
    BusinessKind.agency => l10n.agencyCompanyName,
    BusinessKind.distributor => l10n.distributorCompanyName,
    BusinessKind.products || BusinessKind.factory => l10n.factoryCompanyName,
  };

  String hqLabel(AppLocalizations l10n) => _isAgency ? l10n.countryAndCity : l10n.headquarters;

  String sectorLabel(AppLocalizations l10n) => switch (kind) {
    BusinessKind.agency => l10n.sector,
    BusinessKind.distributor => l10n.distributorSectors,
    BusinessKind.products => l10n.sectorProducts,
    BusinessKind.factory => l10n.industryType,
  };

  String sectorCaption(AppLocalizations l10n, int count) => switch (kind) {
    BusinessKind.distributor => l10n.sectorsSelectedCount(count),
    BusinessKind.factory => l10n.selectedIndustry,
    BusinessKind.agency || BusinessKind.products => l10n.selectedSector,
  };

  String sectorPlaceholder(AppLocalizations l10n) => switch (kind) {
    BusinessKind.distributor => l10n.chooseSectors,
    BusinessKind.factory => l10n.chooseIndustry,
    BusinessKind.agency || BusinessKind.products => l10n.chooseSector,
  };

  String sectorHelper(AppLocalizations l10n) => switch (kind) {
    BusinessKind.agency => l10n.agencySectorHelper,
    BusinessKind.distributor => l10n.multiSectorHelper,
    BusinessKind.products => l10n.singleSectorHelper,
    BusinessKind.factory => l10n.singleIndustryHelper,
  };

  String sectorRequired(AppLocalizations l10n) => _isFactory ? l10n.industryRequired : l10n.sectorRequired;

  String sheetTitle(AppLocalizations l10n) => switch (kind) {
    BusinessKind.agency => l10n.sheetAgencySector,
    BusinessKind.distributor => l10n.sheetDistributorSectors,
    BusinessKind.products => l10n.sheetProductsSector,
    BusinessKind.factory => l10n.sheetIndustry,
  };

  String sheetSubtitle(AppLocalizations l10n) => switch (kind) {
    BusinessKind.distributor => l10n.sheetMultiSectorSub,
    BusinessKind.factory => l10n.sheetIndustrySub,
    BusinessKind.agency || BusinessKind.products => l10n.sheetSingleSectorSub,
  };

  String sheetConfirm(AppLocalizations l10n) => switch (kind) {
    BusinessKind.distributor => l10n.confirmSectors,
    BusinessKind.factory => l10n.confirmIndustry,
    BusinessKind.agency || BusinessKind.products => l10n.confirmSector,
  };

  String supplierTypeLabel(AppLocalizations l10n) => _isFactory ? l10n.facilityType : l10n.supplierType;

  String logoLabel(AppLocalizations l10n) => logoRequired ? l10n.companyLogo : l10n.factoryLogoOptional;

  String logoTitle(AppLocalizations l10n) => logoRequired ? l10n.uploadCompanyLogo : l10n.uploadLogo;

  String logoHint(AppLocalizations l10n) => switch (kind) {
    BusinessKind.agency => l10n.companyLogoHintAgency,
    BusinessKind.distributor => l10n.companyLogoHintDistributor,
    BusinessKind.products || BusinessKind.factory => l10n.logoOptionalHint,
  };

  String crFileLabel(AppLocalizations l10n) => switch (kind) {
    BusinessKind.agency => l10n.crFileAgency,
    BusinessKind.distributor => l10n.crFileDistributor,
    BusinessKind.products || BusinessKind.factory => l10n.crFileIndustrial,
  };

  String reviewNote(AppLocalizations l10n) => switch (kind) {
    BusinessKind.agency => l10n.reviewNoteAgency,
    BusinessKind.distributor => l10n.reviewNoteDistributor,
    BusinessKind.products => l10n.reviewNoteProducts,
    BusinessKind.factory => l10n.reviewNoteFactory,
  };

  String submitLabel(AppLocalizations l10n) => switch (kind) {
    BusinessKind.agency => l10n.submitAgency,
    BusinessKind.distributor => l10n.submitDistributor,
    BusinessKind.products || BusinessKind.factory => l10n.submitGeneric,
  };

  String otpMessage(AppLocalizations l10n, String lastDigits) {
    final account = switch (kind) {
      BusinessKind.agency => l10n.otpAccountAgency,
      BusinessKind.distributor => l10n.otpAccountDistributor,
      BusinessKind.products => l10n.otpAccountProducts,
      BusinessKind.factory => l10n.otpAccountFactory,
    };
    return _isAgency ? l10n.otpSentPhone(account, lastDigits) : l10n.otpSentWhatsapp(account, lastDigits);
  }

  String joinBody(AppLocalizations l10n, {required String name, required String company}) => switch (kind) {
    BusinessKind.agency => l10n.joinBodyAgency(name, company),
    BusinessKind.distributor => l10n.joinBodyDistributor(name, company),
    BusinessKind.products => l10n.joinBodyProducts(name, company),
    BusinessKind.factory => l10n.joinBodyFactory(name, company),
  };
}
