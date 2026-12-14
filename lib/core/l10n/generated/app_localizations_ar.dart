// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appName => 'إتمام';

  @override
  String get splashTagline => 'منصّة الفرص التجارية في السعودية والكويت';

  @override
  String get welcomeTitle => 'كل الفرص التجارية\nبمكان واحد';

  @override
  String get welcomeSubtitle =>
      'بيع واشترِ وأجّر المشاريع، سوم على الفرص، واطلب تمويل لصفقتك مباشرة.';

  @override
  String get categorySaleProjects => 'مشاريع البيع والتقبيل';

  @override
  String get categoryRent => 'إيجار وتنازل';

  @override
  String get categoryAuction => 'السوم المباشر';

  @override
  String get categoryFinancing => 'التمويل والحلول المالية';

  @override
  String get createAccount => 'إنشاء حساب';

  @override
  String get login => 'تسجيل الدخول';

  @override
  String get browseAsGuest => 'تصفّح كزائر';

  @override
  String get welcomeBack => 'أهلاً بعودتك';

  @override
  String get loginSubtitle => 'سجّل دخولك برقم جوالك، وبنبعتلك رمز تحقق';

  @override
  String get phone => 'رقم الجوال';

  @override
  String get password => 'كلمة المرور';

  @override
  String get forgotPassword => 'نسيت كلمة المرور؟';

  @override
  String get genericError => 'صار خطأ، حاول مرة ثانية';

  @override
  String get home => 'الرئيسية';

  @override
  String get profile => 'حسابي';

  @override
  String get comingSoon => 'قيد البناء';

  @override
  String get continueAction => 'متابعة';

  @override
  String stepOf(int current, int total) {
    return '$current / $total';
  }

  @override
  String get accountTypeTitle => 'اختر نوع حسابك';

  @override
  String get accountTypeSubtitle =>
      'اختر النوع المناسب لنشاطك، وبتقدر تغيّره لاحقاً.';

  @override
  String get accountTypeRecommended => 'موصى به';

  @override
  String get accountTypeChangeLater =>
      'بتقدر تغيّر نوع حسابك بأي وقت من الإعدادات';

  @override
  String get accountTypeSellerBuyer => 'بائع / مشتري';

  @override
  String get accountTypeSellerBuyerDesc =>
      'اعرض مشروعك للبيع، سوم، واشترِ فرص جاهزة';

  @override
  String get accountTypeFinancier => 'تمويل مالي';

  @override
  String get accountTypeFinancierDesc => 'اطلب عملاء لبنك أو لشركتك';

  @override
  String get accountTypeVisitor => 'زائر';

  @override
  String get accountTypeVisitorDesc => 'تصفّح المشاريع والسوم بدون ما تسجّل';

  @override
  String get accountTypeBusiness => 'الوكلاء والموزعين والمنتجات';

  @override
  String get accountTypeBusinessDesc =>
      'اعرض وكالتك أو خدمات التوزيع أو منتجاتك بالجملة';

  @override
  String get accountTypeSaudiFactory => 'المصانع السعودية';

  @override
  String get accountTypeSaudiFactoryDesc =>
      'اعرض مصنعك ومنتجاتك للتجار بالكويت';

  @override
  String get registerTitle => 'إنشاء حساب';

  @override
  String get registerSubtitle => '4 بيانات بس وبتصير جاهز';

  @override
  String get addPhoto => 'أضف صورتك الشخصية';

  @override
  String get changePhoto => 'تغيير الصورة';

  @override
  String get photoHint => 'اختياري · بتزيد ثقة المشترين فيك';

  @override
  String get fullName => 'الاسم الكامل';

  @override
  String get fullNameHint => 'اكتب اسمك الكامل';

  @override
  String get country => 'الدولة';

  @override
  String get selectCountry => 'اختر الدولة';

  @override
  String get city => 'المدينة';

  @override
  String get choose => 'اختر';

  @override
  String get cityRequired => 'اختر المدينة';

  @override
  String get passwordHint => '8 أحرف على الأقل';

  @override
  String get bio => 'نبذة عنك (اختياري)';

  @override
  String get bioHint => 'عرّف عن حالك بسطرين: شو مجالك؟ وشو بتدور عليه؟';

  @override
  String get termsPrefix => 'أوافق على ';

  @override
  String get termsAndConditions => 'الشروط والأحكام';

  @override
  String get termsAnd => ' و';

  @override
  String get privacyPolicy => 'سياسة الخصوصية';

  @override
  String get termsRequired => 'لازم توافق على الشروط والأحكام عشان تكمل';

  @override
  String get registerLaterNote =>
      'باقي بياناتك بتكمّلها من «توثيق الحساب»، ولما تضيف أول إعلان بنسألك عن اسمك بس.';

  @override
  String get haveAccount => 'عندك حساب؟  ';

  @override
  String get loginLink => 'سجّل دخول';

  @override
  String get createAccountAction => 'إنشاء الحساب';

  @override
  String get registerSuccessTitle => 'تم إنشاء حسابك\nفي منصة إتمام';

  @override
  String registerSuccessBody(String name) {
    return 'أهلاً فيك يا $name! تصفّح كل الفرص هلأ، ولما تضيف إعلان أو تسوم بنطلب منك تكمّل باقي بياناتك.';
  }

  @override
  String get startNow => 'ابدأ الآن';

  @override
  String get change => 'تغيير';

  @override
  String get confirm => 'تأكيد';

  @override
  String get showMore => '+ المزيد';

  @override
  String get showLess => 'إخفاء';

  @override
  String get businessKindTitle => 'شو نوع نشاطك؟';

  @override
  String get businessKindSubtitle => 'اختر النوع عشان نجهّزلك الخطوات المناسبة';

  @override
  String get kindAgency => 'وكالة';

  @override
  String get kindAgencyDesc => 'عندك وكالة حصرية أو علامة تجارية';

  @override
  String get kindDistributor => 'موزّع';

  @override
  String get kindDistributorDesc => 'شركة توزيع بتغطي مناطق وقنوات بيع';

  @override
  String get kindProducts => 'منتجات بالجملة';

  @override
  String get kindProductsDesc => 'مصنع أو مورد بيبيع كميات وجملة';

  @override
  String get businessTitleAgency => 'إنشاء حساب وكالة';

  @override
  String get businessTitleDistributor => 'إنشاء حساب موزّع';

  @override
  String get businessTitleProducts => 'إنشاء حساب منتجات';

  @override
  String get businessTitleFactory => 'إنشاء حساب مصنع';

  @override
  String stepProgress(int current, int total, String title) {
    return 'الخطوة $current من $total · $title';
  }

  @override
  String nextTo(String title) {
    return 'التالي · $title';
  }

  @override
  String get stepAgencyPerson => 'بيانات ممثل الوكالة';

  @override
  String get stepResponsiblePerson => 'بيانات الشخص المسؤول';

  @override
  String get stepAgencyCompany => 'بيانات الوكالة';

  @override
  String get stepDistributorCompany => 'بيانات شركة التوزيع';

  @override
  String get stepProductsCompany => 'بيانات المصنع / المورد';

  @override
  String get stepFactoryCompany => 'بيانات المصنع';

  @override
  String get stepOperations => 'القدرة التشغيلية';

  @override
  String get stepVerification => 'بيانات التوثيق';

  @override
  String get stepVerificationOptional => 'بيانات التوثيق (اختياري)';

  @override
  String get sectionAccountData => 'بيانات إنشاء الحساب';

  @override
  String get sectionAgencyPersonSub => 'بيانات ممثل الوكالة اللي بيدير الحساب';

  @override
  String get sectionDistributorPersonSub => 'الشخص اللي بيدير حساب التوزيع';

  @override
  String get sectionProductsPersonSub => 'الشخص اللي بيدير حساب المنتجات';

  @override
  String get sectionFactoryPersonSub => 'الشخص اللي بيدير حساب المصنع';

  @override
  String get agencyPhoto => 'صورتك الشخصية';

  @override
  String get agencyPhotoHint => 'صورة ممثل الوكالة نفسه';

  @override
  String get agencyRepName => 'الاسم الكامل لممثل الوكالة';

  @override
  String get personNameHelper => 'اسم الشخص اللي بيدير الحساب';

  @override
  String get jobTitle => 'الصفة / المسمى الوظيفي';

  @override
  String get jobTitleRequired => 'اختر الصفة';

  @override
  String get phoneWhatsapp => 'رقم الجوال (واتساب)';

  @override
  String get phoneOtpHelper => 'أساسي للتفعيل برمز التحقق (OTP) وللتواصل معك';

  @override
  String get sectionDistributorCompany => 'بيانات شركة / مؤسسة التوزيع';

  @override
  String get sectionAgencyCompanySub => 'بيانات الشركة اللي بتظهر ع بطاقاتك';

  @override
  String get sectionDistributorCompanySub =>
      'بيانات الشركة اللي بتظهر للمصانع والوكالات';

  @override
  String get sectionProductsCompanySub => 'مخصصة لبيع الكميات والجملة';

  @override
  String get sectionFactoryCompanySub => 'بتظهر للتجار بالكويت';

  @override
  String get companyLogo => 'شعار الشركة (Logo)';

  @override
  String get uploadCompanyLogo => 'ارفع شعار الشركة';

  @override
  String get companyLogoHintAgency =>
      'بيرفع مصداقية حسابك ع البطاقات · PNG أو JPG';

  @override
  String get companyLogoHintDistributor =>
      'بيظهر ع بطاقتك للمصانع · PNG أو JPG';

  @override
  String get factoryLogoOptional => 'شعار المصنع أو الشركة (Logo) · اختياري';

  @override
  String get uploadLogo => 'ارفع الشعار';

  @override
  String get logoOptionalHint => 'اختياري وقت التسجيل · PNG أو JPG';

  @override
  String get logoUploaded => 'تم رفع الشعار';

  @override
  String get tapToChange => 'اضغط للتغيير';

  @override
  String get logoRequired => 'ارفع شعار الشركة';

  @override
  String get agencyCompanyName => 'اسم الشركة / المؤسسة الرسمي';

  @override
  String get distributorCompanyName => 'اسم شركة / مؤسسة التوزيع';

  @override
  String get factoryCompanyName => 'اسم المصنع / الشركة / المؤسسة';

  @override
  String get companyNameHint => 'اكتب الاسم الرسمي';

  @override
  String get companyNameRequired => 'اكتب اسم الشركة';

  @override
  String get brandName => 'اسم العلامة التجارية (Brand Name) · اختياري';

  @override
  String get brandNameHint => 'إذا اسم الماركة غير اسم السجل التجاري';

  @override
  String get countryAndCity => 'الدولة والمدينة';

  @override
  String get headquarters => 'المقر الرئيسي (الدولة والمدينة)';

  @override
  String get establishedYear => 'سنة التأسيس / بداية النشاط';

  @override
  String get establishedYearHint => 'مثلاً 2015';

  @override
  String get establishedYearHelper => 'بتعطي ثقة فورية للمصانع والوكالات';

  @override
  String get establishedYearInvalid => 'اكتب سنة صحيحة';

  @override
  String get coverageAreas => 'مناطق التغطية الفعلية';

  @override
  String get coverageHelper => 'بتقدر تختار أكثر من مدينة أو منطقة';

  @override
  String get coverageRequired => 'اختر منطقة وحدة على الأقل';

  @override
  String get sector => 'القطاع';

  @override
  String get sectorProducts => 'القطاع / مجال المنتجات';

  @override
  String get distributorSectors => 'القطاعات / المجالات اللي بتوزّع فيها';

  @override
  String get industryType => 'نوع الصناعة';

  @override
  String get selectedSector => 'القطاع المختار';

  @override
  String get selectedIndustry => 'الصناعة المختارة';

  @override
  String sectorsSelectedCount(int count) {
    return '$count قطاعات مختارة';
  }

  @override
  String get chooseSector => 'اختر القطاع';

  @override
  String get chooseSectors => 'اختر القطاعات';

  @override
  String get chooseIndustry => 'اختر نوع الصناعة';

  @override
  String get sectorRequired => 'اختر القطاع';

  @override
  String get industryRequired => 'اختر نوع الصناعة';

  @override
  String get agencySectorHelper =>
      'بتختار قطاع واحد بس، وبيظهر ع بطاقات وكالتك';

  @override
  String get singleSectorHelper => 'بتختار قطاع واحد بس';

  @override
  String get multiSectorHelper => 'بتقدر تختار أكثر من قطاع';

  @override
  String get singleIndustryHelper => 'بتختار نوع صناعة واحد بس';

  @override
  String get sheetAgencySector => 'اختر قطاع وكالتك';

  @override
  String get sheetDistributorSectors => 'اختر القطاعات اللي بتوزّع فيها';

  @override
  String get sheetProductsSector => 'اختر قطاع منتجاتك';

  @override
  String get sheetIndustry => 'اختر نوع الصناعة';

  @override
  String get sheetSingleSectorSub =>
      'قطاع واحد بس، وبتقدر تغيّره بعدين من الإعدادات';

  @override
  String get sheetMultiSectorSub => 'بتقدر تختار أكثر من قطاع';

  @override
  String get sheetIndustrySub =>
      'نوع صناعة واحد بس، وبتقدر تغيّره بعدين من الإعدادات';

  @override
  String get confirmSector => 'تأكيد القطاع';

  @override
  String get confirmSectors => 'تأكيد القطاعات';

  @override
  String get confirmIndustry => 'تأكيد الصناعة';

  @override
  String get supplierType => 'نوع المورد';

  @override
  String get facilityType => 'نوع المنشأة';

  @override
  String get supplierTypeRequired => 'اختر النوع';

  @override
  String get shippingScope => 'نطاق التوريد / الشحن';

  @override
  String get shippingHelper => 'بتقدر تختار أكثر من نطاق';

  @override
  String get shippingRequired => 'اختر نطاق واحد على الأقل';

  @override
  String get sectionOperationsSub => 'بتبيّن للمصانع قديش بتقدر توزّع';

  @override
  String get fleetSize => 'حجم الأسطول (عدد السيارات)';

  @override
  String get fleetSizeHint => 'مثلاً 18 سيارة';

  @override
  String get pointsOfSale => 'عدد نقاط البيع المغطاة';

  @override
  String get pointsOfSaleHint => 'مثلاً 220 نقطة بيع';

  @override
  String get numberRequired => 'اكتب رقم';

  @override
  String get channels => 'قنوات التوزيع اللي بتغطيها';

  @override
  String get channelsHelper => 'بتقدر تختار أكثر من قناة';

  @override
  String get channelsRequired => 'اختر قناة وحدة على الأقل';

  @override
  String get sectionVerificationAgencySub =>
      'بنوثّق حسابك عشان يظهر عليه علامة التوثيق';

  @override
  String get sectionVerificationOptionalSub =>
      'اختيارية وقت التسجيل · للحصول على شارة «موثّق»';

  @override
  String get crNumber => 'رقم السجل التجاري';

  @override
  String get crNumberHint => 'مثلاً 1010 456 789';

  @override
  String get crNumberRequired => 'اكتب رقم السجل التجاري';

  @override
  String get crFileAgency =>
      'صورة السجل التجاري أو شهادة تسجيل العلامة التجارية';

  @override
  String get crFileDistributor => 'صورة السجل التجاري (PDF / صورة)';

  @override
  String get crFileIndustrial =>
      'صورة السجل التجاري أو الرخصة الصناعية (PDF / صورة)';

  @override
  String get uploadCrFile => 'ارفع صورة السجل';

  @override
  String get crFileHint => 'PDF أو صورة · حجم أقصى 10 MB';

  @override
  String get crFileRequired => 'ارفع صورة السجل التجاري';

  @override
  String get fileTooLarge => 'الملف أكبر من 10 MB، اختر ملف أصغر';

  @override
  String fileUploadedMeta(String type, String size) {
    return '$type · $size · تم الرفع';
  }

  @override
  String get reviewNoteAgency =>
      'بنراجع بيانات التوثيق خلال 24 ساعة، وبعدها بيظهر على حساب الوكالة علامة التوثيق.';

  @override
  String get reviewNoteDistributor =>
      'بتقدر تتخطّى التوثيق هلأ وتكمّله بعدين من الإعدادات، بس شارة «موثّق» بتزيد ثقة المصانع فيك.';

  @override
  String get reviewNoteProducts =>
      'بتقدر تتخطّى التوثيق هلأ وتكمّله بعدين من الإعدادات، بس شارة «موثّق» بتزيد ثقة التجار بمنتجاتك.';

  @override
  String get reviewNoteFactory =>
      'بتقدر تتخطّى التوثيق هلأ وتكمّله بعدين من الإعدادات، بس شارة «موثّق» بتزيد ثقة التجار الكويتيين بمصنعك.';

  @override
  String get submitAgency => 'إنشاء حساب الوكالة';

  @override
  String get submitDistributor => 'إنشاء حساب الموزّع';

  @override
  String get submitGeneric => 'إنشاء الحساب';

  @override
  String get skipVerification => 'تخطّي التوثيق وإنشاء الحساب';

  @override
  String get otpTitle => 'رمز التحقق';

  @override
  String otpSentPhone(String account, String digits) {
    return 'أرسلنا رمز تفعيل $account لجوالك المنتهي بـ $digits';
  }

  @override
  String otpSentWhatsapp(String account, String digits) {
    return 'أرسلنا رمز تفعيل $account لواتسابك المنتهي بـ $digits';
  }

  @override
  String get otpAccountAgency => 'حساب الوكالة';

  @override
  String get otpAccountDistributor => 'حساب الموزّع';

  @override
  String get otpAccountProducts => 'حساب المنتجات';

  @override
  String get otpAccountFactory => 'حساب المصنع';

  @override
  String get otpStepAccount => '1 · بيانات الحساب';

  @override
  String get otpStepCode => '2 · رمز التحقق';

  @override
  String get otpStepDone => '3 · تم الانضمام';

  @override
  String get otpEnterCode => 'دخّل الرمز';

  @override
  String get otpResendIn => 'ما وصلك؟ بتقدر تعيد الإرسال بعد';

  @override
  String get otpResend => 'ما وصلك؟ أعد إرسال الرمز';

  @override
  String get otpResent => 'أرسلنا رمز جديد';

  @override
  String get otpChangeNumber => 'تغيير الرقم';

  @override
  String get joinTitle => 'شكراً لك على انضمامك\nفي منصة إتمام';

  @override
  String joinBodyAgency(String name, String company) {
    return 'أهلاً فيك يا $name، حساب وكالة «$company» صار جاهز. بنراجع بيانات التوثيق خلال 24 ساعة وبيظهر ع حسابك علامة التوثيق.';
  }

  @override
  String joinBodyDistributor(String name, String company) {
    return 'أهلاً فيك يا $name، حساب الموزّع «$company» صار جاهز، وصار فيك تتواصل مع المصانع والوكالات.';
  }

  @override
  String joinBodyProducts(String name, String company) {
    return 'أهلاً فيك يا $name، حساب «$company» صار جاهز، وصار فيك تعرض منتجاتك للتجار بالجملة.';
  }

  @override
  String joinBodyFactory(String name, String company) {
    return 'أهلاً فيك يا $name، حساب «$company» صار جاهز، وصار فيك توصل للتجار بالكويت.';
  }

  @override
  String get forgotSubtitle => 'دخّل رقم جوالك وبنرسلك رمز تحقق';

  @override
  String get resetStepPhone => '1 · رقم الجوال';

  @override
  String get resetStepPassword => '3 · كلمة جديدة';

  @override
  String get resetSmsNote => 'الرمز بيوصلك برسالة نصية على نفس الرقم';

  @override
  String get rememberedIt => 'تذكرتها؟  ';

  @override
  String get sendCode => 'إرسال الرمز';

  @override
  String resetCodeSent(int length, String digits) {
    return 'أرسلنا رمز من $length أرقام على رقمك المنتهي بـ $digits';
  }

  @override
  String get newPasswordTitle => 'كلمة مرور جديدة';

  @override
  String get newPasswordSubtitle => 'اختر كلمة مرور قوية ما استخدمتها قبل';

  @override
  String get newPasswordLabel => 'كلمة المرور الجديدة';

  @override
  String get confirmPasswordLabel => 'تأكيد كلمة المرور';

  @override
  String get passwordRuleLength => '8 أحرف على الأقل';

  @override
  String get passwordRuleUpperDigit => 'حرف كبير ورقم';

  @override
  String get passwordRuleMatch => 'الكلمتين متطابقتين';

  @override
  String get savePassword => 'حفظ كلمة المرور';

  @override
  String get passwordChangedTitle => 'تم تغيير كلمة المرور';

  @override
  String get passwordChangedBody => 'سجّل دخولك هلأ بكلمة المرور الجديدة.';

  @override
  String homeGreeting(String name) {
    return 'هلا والله يا $name';
  }

  @override
  String get homeGreetingGuest => 'يا هلا ومرحبا';

  @override
  String get homeSubtitle => 'وش تدوّر عليه اليوم؟';

  @override
  String get homeSearchHint => 'ابحث عن مشروع، سوم أو برقم الإعلان…';

  @override
  String get notifications => 'الإشعارات';

  @override
  String get search => 'البحث';

  @override
  String get chooseCountry => 'اختر دولتك';

  @override
  String get addYourStory => 'أضف قصتك';

  @override
  String get seeAll => 'عرض الكل';

  @override
  String get categories => 'الأقسام';

  @override
  String get categorySales => 'مشاريع البيع والتقبيل';

  @override
  String get categorySalesHint => 'مطاعم، محلات، مقاهي';

  @override
  String get categoryPrivate => 'المشاريع الخاصة';

  @override
  String get categoryPrivateHint => 'بيانات سرّية بموافقة المالك';

  @override
  String get categoryRentals => 'إيجار وتنازل';

  @override
  String get categoryRentalsHint => 'شقق، فلل، مكاتب، شاليهات';

  @override
  String get categoryAuctions => 'السوم المباشر';

  @override
  String get categoryAuctionsHint => 'زايد على المشاريع';

  @override
  String get categoryFinance => 'التمويل والحلول';

  @override
  String get categoryFinancingHint => 'تمويل، تقسيط، حلول للشركات';

  @override
  String get categorySold => 'تم البيع';

  @override
  String get categorySoldHint => 'صفقات تمّت على إتمام';

  @override
  String get categoryAgencies => 'الوكالات والتوزيع';

  @override
  String get categoryAgenciesHint => 'وكالات، موزعين، ومنتجات جملة';

  @override
  String get categorySaudiIndustries => 'الصناعات والمنتجات السعودية';

  @override
  String get categorySaudiIndustriesHint => 'مصانع سعودية بتورّد للكويت';

  @override
  String get newTag => 'جديد';

  @override
  String endingSoonTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مزادات تنتهي خلال ساعة!',
      two: 'مزادين بينتهوا خلال ساعة!',
      one: 'مزاد بينتهي خلال ساعة!',
    );
    return '$_temp0';
  }

  @override
  String get endingSoonSection => 'سوم ينتهي قريباً';

  @override
  String get bidNow => 'زايد الحين';

  @override
  String get highestBid => 'أعلى سوم';

  @override
  String get unitHour => 'س';

  @override
  String get unitMinute => 'د';

  @override
  String get unitSecond => 'ث';

  @override
  String get allProjects => 'كل المشاريع';

  @override
  String get seeAllProjects => 'عرض كل المشاريع';

  @override
  String get filterAll => 'الكل';

  @override
  String get filterSale => 'البيع والتقبيل';

  @override
  String get filterPrivate => 'الخاصة';

  @override
  String get filterRent => 'إيجار';

  @override
  String get filterAuction => 'سوم';

  @override
  String get filterFinancing => 'التمويل';

  @override
  String get filterSold => 'تم البيع';

  @override
  String get filterAgencies => 'وكالات';

  @override
  String get filterDistributors => 'موزعين';

  @override
  String get filterProducts => 'منتجات';

  @override
  String get filterSaudiFactories => 'مصانع سعودية';

  @override
  String get filterPrice => 'السعر';

  @override
  String priceUnder(String amount) {
    return 'أقل من $amount';
  }

  @override
  String get badgeForSale => 'للبيع';

  @override
  String get badgePrivate => 'خاص';

  @override
  String get badgeFinancing => 'تمويل';

  @override
  String get badgeAgency => 'وكالة';

  @override
  String get badgeDistributor => 'موزّع';

  @override
  String get badgeProduct => 'منتج';

  @override
  String get badgeFactory => 'مصنع';

  @override
  String get priceOnRequest => 'السعر عند التواصل';

  @override
  String lastBid(String amount) {
    return 'آخر سوم $amount';
  }

  @override
  String get perMonth => 'شهري';

  @override
  String get perYear => 'سنوي';

  @override
  String get noListingsTitle => 'ما في إعلانات بهالفلتر';

  @override
  String get noListingsBody => 'جرّب نوع تاني أو ارفع سقف السعر';

  @override
  String get clearFilters => 'امسح الفلاتر';

  @override
  String get retry => 'حاول مرة ثانية';

  @override
  String get addYourListing => 'أضف إعلانك';

  @override
  String get myDeals => 'صفقاتي';

  @override
  String get messages => 'الرسائل';

  @override
  String get listingDetails => 'تفاصيل الإعلان';

  @override
  String get auctionDetails => 'تفاصيل السوم';

  @override
  String get priceFilterTitle => 'حدّد سقف السعر';

  @override
  String get priceFilterSubtitle => 'العملة بتتغيّر تلقائياً حسب دولتك';

  @override
  String get priceLessThan => 'أقل من';

  @override
  String get quickPicks => 'سريع';

  @override
  String get currency => 'العملة';

  @override
  String get applyFilter => 'تطبيق الفلتر';

  @override
  String get clearFilter => 'إلغاء الفلتر';

  @override
  String get more => 'المزيد';

  @override
  String get close => 'إغلاق';

  @override
  String get like => 'إعجاب';

  @override
  String get viewListing => 'شوف الإعلان';

  @override
  String get storyReplyHint => 'رد على الستوري…';

  @override
  String get storyReplySent => 'انبعت ردّك';

  @override
  String get storyReport => 'الإبلاغ عن القصة';

  @override
  String get storyReported => 'وصلنا بلاغك، شكراً إلك';

  @override
  String get storyMute => 'كتم القصص';

  @override
  String storyMuted(String name) {
    return 'ما رح تشوف قصص $name بالشريط';
  }

  @override
  String get storyPublished => 'انشرت قصتك 🎉';

  @override
  String get storyAddText => 'نص';

  @override
  String get storyTextHint => 'اكتب كلمتين عن إعلانك…';

  @override
  String get storySticker => 'ملصق';

  @override
  String get storyLinkListing => 'اربط إعلان';

  @override
  String get storyLinkListingHint => 'اللي بيشوف القصة بيقدر يفتح الإعلان';

  @override
  String get storyUnlinkListing => 'شيل الربط';

  @override
  String storyLinkedTo(String title) {
    return 'مرتبطة بإعلان: $title';
  }

  @override
  String get storyMusic => 'موسيقى';

  @override
  String get storyFromGallery => 'من المعرض';

  @override
  String get storyAddImage => 'أضف صورة';

  @override
  String get storyPublishNow => 'نشر الآن ←';

  @override
  String get storyPublishToStory => 'نشر في قصتك';

  @override
  String get financingTitle => 'التمويل والحلول المالية';

  @override
  String get financingIndividualsHint =>
      'تواصل مباشرة مع ممولين أفراد ومندوبي بنوك';

  @override
  String get financingCompaniesHint => 'جهات وشركات بتموّل الشركات والمشاريع';

  @override
  String get financingIndividualsTab => 'الأفراد';

  @override
  String get financingCompaniesTab => 'الشركات';

  @override
  String get searchFinanciersHint => 'ابحث باسم الممول أو البنك…';

  @override
  String get searchCompaniesHint => 'ابحث باسم الشركة أو نوع التمويل…';

  @override
  String financiersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ممول متاح',
      few: '$count ممولين متاحين',
      two: 'ممولين متاحين',
      one: 'ممول واحد متاح',
      zero: 'ما في ممولين',
    );
    return '$_temp0';
  }

  @override
  String financingCompaniesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count جهة تمويل',
      few: '$count جهات تمويل',
      two: 'جهتين تمويل',
      one: 'جهة تمويل وحدة',
      zero: 'ما في جهات تمويل',
    );
    return '$_temp0';
  }

  @override
  String get financingViaBank => 'بنك';

  @override
  String get financingViaCompany => 'شركة';

  @override
  String get financingIndividual => 'فرد';

  @override
  String get financingTagCompanies => 'شركات';

  @override
  String get advertiserDetails => 'تفاصيل المعلن';

  @override
  String get noFinanciersTitle => 'ما لقينا معلنين';

  @override
  String get noFinanciersBody => 'جرّب كلمة تانية أو غيّر الدولة والمدينة';

  @override
  String get resetFilter => 'مسح الفلتر';

  @override
  String get filterAdvertisers => 'فلترة المعلنين';

  @override
  String get filterAdvertisersHint =>
      'اختر الدولة والمدينة اللي بدك تشوف معلنينها';

  @override
  String get showAdvertisers => 'عرض المعلنين';

  @override
  String get allCities => 'كل المدن';

  @override
  String get clear => 'مسح';

  @override
  String get financingTypeLabel => 'نوع التمويل';

  @override
  String get individualFinancing => 'تمويل أفراد';

  @override
  String get companyFinancing => 'تمويل شركات';

  @override
  String get financesVia => 'يموّل عن طريق';

  @override
  String get employer => 'جهة العمل';

  @override
  String get companySizes => 'حجم الشركات';

  @override
  String get license => 'الترخيص';

  @override
  String get phoneNumber => 'رقم الجوال';

  @override
  String get cityAndCountry => 'المدينة والدولة';

  @override
  String get adDate => 'تاريخ الإعلان';

  @override
  String get adText => 'نص الإعلان';

  @override
  String get contactViaChat => 'تواصل عبر الشات';

  @override
  String get contactViaWhatsApp => 'تواصل عبر واتساب';

  @override
  String financingWhatsAppMessage(String name) {
    return 'مرحبا $name، شفت إعلان التمويل تبعك على إتمام وحابب أستفسر.';
  }

  @override
  String get whatsAppUnavailable => 'ما قدرنا نفتح واتساب على جهازك';

  @override
  String projectCategory(String key) {
    String _temp0 = intl.Intl.selectLogic(key, {
      'restaurant': 'مطاعم',
      'cafe': 'مقاهي',
      'women_salon': 'صالونات كوافير',
      'men_salon': 'صالونات رجال',
      'company': 'شركات',
      'factory': 'مصانع',
      'shop': 'محلات',
      'jewelry': 'مجوهرات',
      'chalet': 'شاليهات',
      'project': 'مشاريع',
      'bakery': 'مخابز',
      'kitchen': 'مطابخ',
      'central_kitchen': 'مطابخ مركزية',
      'platform': 'منصات إلكترونية',
      'gym': 'نوادي وصالات رياضية',
      'flowers': 'ورد',
      'perfumes': 'عطور وبخور',
      'office': 'مكاتب',
      'clinic': 'عيادات طبية',
      'license': 'رخص تجارية',
      'juice': 'عصائر',
      'vacant_shop': 'خلو',
      'clothes': 'ملابس',
      'grocery': 'بقالة',
      'sweets': 'حلويات',
      'contracting': 'مقاولات',
      'carpentry': 'منجرة',
      'health_institute': 'معاهد صحية وعلاج طبيعي',
      'produce': 'خضار وفواكه',
      'refreshments': 'المرطبات',
      'electronics': 'إلكترونيات',
      'animals': 'حيوانات',
      'distinctive_plates': 'اللوحات المميزة',
      'other': 'أخرى',
      'car_wash': 'غسيل سيارات',
      'cars': 'سيارات',
    });
    return '$_temp0';
  }

  @override
  String projectCategoryShort(String key) {
    String _temp0 = intl.Intl.selectLogic(key, {
      'restaurant': 'مطاعم',
      'cafe': 'مقاهي',
      'women_salon': 'كوافير نساء',
      'men_salon': 'كوافير رجال',
      'company': 'شركات',
      'factory': 'مصانع',
      'shop': 'محلات',
      'jewelry': 'مجوهرات',
      'chalet': 'شاليهات',
      'project': 'مشاريع',
      'bakery': 'مخابز',
      'kitchen': 'مطابخ',
      'central_kitchen': 'مطابخ مركزية',
      'platform': 'منصات إلكترونية',
      'gym': 'نوادي رياضية',
      'flowers': 'ورد',
      'perfumes': 'عطور وبخور',
      'office': 'مكاتب',
      'clinic': 'عيادات طبية',
      'license': 'رخص تجارية',
      'juice': 'عصائر',
      'vacant_shop': 'خلو',
      'clothes': 'ملابس',
      'grocery': 'بقالة',
      'sweets': 'حلويات',
      'contracting': 'مقاولات',
      'carpentry': 'منجرة',
      'health_institute': 'معاهد صحية',
      'produce': 'خضار وفواكه',
      'refreshments': 'مرطبات',
      'electronics': 'إلكترونيات',
      'animals': 'حيوانات',
      'distinctive_plates': 'اللوحات المميزة',
      'other': 'أخرى',
      'car_wash': 'غسيل سيارات',
      'cars': 'سيارات',
    });
    return '$_temp0';
  }

  @override
  String projectsCount(int count, String formatted) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$formatted مشروع',
      few: '$formatted مشاريع',
      two: 'مشروعين',
      one: 'مشروع واحد',
      zero: 'ما في مشاريع',
    );
    return '$_temp0';
  }

  @override
  String projectsSectionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count قسم',
      few: '$count أقسام',
      two: 'قسمين',
      one: 'قسم واحد',
    );
    return '$_temp0';
  }

  @override
  String get allTypes => 'كل الأنواع';

  @override
  String get projectsSearchHint => 'ابحث بالاسم، المدينة أو رقم الإعلان…';

  @override
  String get filter => 'فلتر';

  @override
  String get sortBy => 'ترتيب';

  @override
  String get sortNewest => 'الأحدث';

  @override
  String get sortPriceLow => 'الأقل سعراً';

  @override
  String get sortPriceHigh => 'الأعلى سعراً';

  @override
  String get sortMostViewed => 'الأكثر مشاهدة';

  @override
  String get noProjectsTitle => 'ما لقينا مشاريع';

  @override
  String get noProjectsBody => 'جرّب كلمة تانية أو خفّف الفلتر';

  @override
  String get filterTitle => 'الفلتر';

  @override
  String get filterSubtitle => 'حدّد اللي بدك ياه وبنطلعلك النتائج';

  @override
  String get filterSections => 'الأقسام';

  @override
  String filterSectionsHint(int count) {
    return 'كل الأقسام ($count) · بتقدر تختار أكتر من قسم';
  }

  @override
  String get filterCountryHint => 'العملة بتتغيّر حسب الدولة';

  @override
  String filterCitiesOf(String country) {
    return 'مدن $country';
  }

  @override
  String get chooseCountryFirst => 'اختر الدولة أول عشان تطلعلك مدنها';

  @override
  String priceCapLabel(String amount, String currency) {
    return 'أقل من $amount $currency';
  }

  @override
  String get priceCapOff => 'بدون سقف للسعر';

  @override
  String get priceCapHint =>
      'السعر بعملة الدولة المختارة · اضغط ✎ لتعدّل المبلغ';

  @override
  String get editAmount => 'تعديل المبلغ';

  @override
  String get verifiedOnlyTitle => 'المعلنين الموثوقين فقط ✓';

  @override
  String get verifiedOnlyHint =>
      'إعلانات من حسابات موثّقة بالهوية والسجل التجاري';

  @override
  String showProjectsCount(int count, String formatted) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'عرض $formatted مشروع',
      few: 'عرض $formatted مشاريع',
      two: 'عرض مشروعين',
      one: 'عرض مشروع واحد',
      zero: 'ما في نتائج',
    );
    return '$_temp0';
  }

  @override
  String get showResults => 'عرض النتائج';

  @override
  String get clearAll => 'مسح الكل';

  @override
  String get sellerSection => 'المعلن';

  @override
  String verifiedMemberSince(String year) {
    return 'موثّق · عضو منذ $year';
  }

  @override
  String memberSince(String year) {
    return 'عضو منذ $year';
  }

  @override
  String get sellerProfile => 'بروفايل البائع';

  @override
  String get chatWithSeller => 'شات مع المعلن';

  @override
  String get adNumber => 'رقم الإعلان';

  @override
  String get viewsLabel => 'مشاهدة';

  @override
  String get askingPrice => 'السعر المطلوب';

  @override
  String get negotiable => 'قابل للتفاوض';

  @override
  String get projectStatus => 'حالة المشروع';

  @override
  String get projectStage => 'مرحلة المشروع';

  @override
  String get stageStopped => 'واقف';

  @override
  String get stagePartial => 'تشغيل جزئي';

  @override
  String get stageOperating => 'تشغيل فعلي';

  @override
  String get offeredShare => 'نسبة الحصة المعروضة';

  @override
  String shareFull(int percent) {
    return '$percent% · بيع كامل';
  }

  @override
  String sharePartial(int percent) {
    return '$percent% · بيع جزئي';
  }

  @override
  String get rentTitle => 'الإيجار والعقد';

  @override
  String get annualRent => 'الإيجار السنوي';

  @override
  String get contractRemaining => 'مدة العقد المتبقية';

  @override
  String get rentRemaining => 'باقي لانتهاء الإيجار السنوي';

  @override
  String get hostingTitle => 'الاستضافة والتكاليف';

  @override
  String get hostingAnnual => 'تكلفة السيرفرات السنوية';

  @override
  String get prepaidSubscriptions => 'اشتراكات مدفوعة مقدماً';

  @override
  String get hostingRemaining => 'باقي لتجديد الاستضافة';

  @override
  String monthsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'باقي $count شهر',
      few: 'باقي $count أشهر',
      two: 'باقي شهرين',
      one: 'باقي شهر',
      zero: 'انتهت المدة',
    );
    return '$_temp0';
  }

  @override
  String endsOn(String date) {
    return 'ينتهي $date';
  }

  @override
  String expiredOn(String date) {
    return 'انتهت $date';
  }

  @override
  String paidMonths(int paid, int total) {
    return 'مدفوع $paid من $total شهر';
  }

  @override
  String get fullDescription => 'الوصف الكامل';

  @override
  String get saleIncludes => 'يشمل البيع';

  @override
  String get saleReason => 'سبب البيع';

  @override
  String get licenses => 'التراخيص';

  @override
  String get licenseActive => 'ساري';

  @override
  String get licenseInactive => 'غير ساري';

  @override
  String get attachedDocuments => 'المستندات المرفقة من البائع';

  @override
  String filesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ملف',
      few: '$count ملفات',
      two: 'ملفين',
      one: 'ملف واحد',
    );
    return '$_temp0';
  }

  @override
  String get viewFile => 'عرض';

  @override
  String get documentImage => 'صورة';

  @override
  String get mapLocation => 'الموقع على الخريطة';

  @override
  String get openInMaps => 'فتح في الخرائط';

  @override
  String get reportAd => 'الإبلاغ عن الإعلان';

  @override
  String get callAction => 'اتصال';

  @override
  String get whatsappAction => 'واتساب';

  @override
  String get chatAction => 'تواصل بالشات';

  @override
  String get favoriteAdded => 'انضاف للمفضلة';

  @override
  String get favoriteRemoved => 'انشال من المفضلة';

  @override
  String get linkCopied => 'تم نسخ رابط الإعلان';

  @override
  String get share => 'مشاركة';

  @override
  String get favorite => 'المفضلة';

  @override
  String projectWhatsAppMessage(String title, String number) {
    return 'مرحبا، شفت إعلانك «$title» (#$number) على إتمام وحابب أستفسر.';
  }

  @override
  String get reportTitle => 'ليش بدك تبلّغ عن الإعلان؟';

  @override
  String get reportWrongInfo => 'معلومات غير صحيحة';

  @override
  String get reportDuplicate => 'إعلان مكرر';

  @override
  String get reportSold => 'المشروع انباع';

  @override
  String get reportScam => 'احتيال أو نصب';

  @override
  String get reportOtherReason => 'سبب آخر';

  @override
  String get reportSent => 'وصلنا بلاغك، شكراً إلك';

  @override
  String get sendReport => 'إرسال البلاغ';

  @override
  String get callUnavailable => 'ما قدرنا نفتح الاتصال';

  @override
  String get mapsUnavailable => 'ما قدرنا نفتح الخرائط';

  @override
  String get documentUnavailable => 'الملف لسا مش متاح';

  @override
  String get sortEndingSoon => 'ينتهي قريبًا';

  @override
  String get endingSoonBadge => 'ينتهي قريباً';

  @override
  String get endingSoonFilterHint =>
      'اعرض السوم اللي باقي على نهايته أقل من 24 ساعة';

  @override
  String get auctionsTitle => 'السوم المباشر';

  @override
  String auctionsCount(int count, String formatted) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$formatted سوم شغّال',
      few: '$formatted سومات شغّالة',
      two: 'سومين شغّالين',
      one: 'سوم واحد شغّال',
      zero: 'ما في سوم شغّال',
    );
    return '$_temp0';
  }

  @override
  String get allSections => 'كل الأقسام';

  @override
  String get auctionsFilterTitle => 'فلتر السوم';

  @override
  String get auctionsFilterSubtitle =>
      'حدّد القسم والدولة والسعر وبنطلعلك السوم الشغّال';

  @override
  String showAuctionsCount(int count, String formatted) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'عرض $formatted سوم',
      few: 'عرض $formatted سومات',
      two: 'عرض سومين',
      one: 'عرض سوم واحد',
      zero: 'ما في نتائج',
    );
    return '$_temp0';
  }

  @override
  String get noAuctionsTitle => 'ما لقينا سوم';

  @override
  String highestBidCaption(String currency) {
    return 'أعلى سوم · $currency';
  }

  @override
  String get liveAuction => 'سوم مباشر';

  @override
  String get currentBid => 'السوم الحالي';

  @override
  String get auctionDetailsTitle => 'تفاصيل السوم';

  @override
  String get auctionEndsIn => 'ينتهي السوم خلال';

  @override
  String get auctionEnded => 'انتهى السوم';

  @override
  String get unitDay => 'يوم';

  @override
  String get unitHourFull => 'ساعة';

  @override
  String get unitMinuteFull => 'دقيقة';

  @override
  String get unitSecondFull => 'ثانية';

  @override
  String openingPrice(String amount) {
    return 'سعر الافتتاح $amount';
  }

  @override
  String get minIncrement => 'أقل زيادة';

  @override
  String get bidsCountLabel => 'عدد السومات';

  @override
  String get biddersLabel => 'المزايدين';

  @override
  String bidsCount(int count) {
    return '$count سوم';
  }

  @override
  String biddersCount(int count) {
    return '$count مزايد';
  }

  @override
  String get bidHistory => 'سجل السوم';

  @override
  String get topBid => 'الأعلى';

  @override
  String get placeBid => 'قدّم سومك';

  @override
  String get currentBidTop => 'السوم الحالي (الأعلى)';

  @override
  String get minAllowedIncrement => 'أقل زيادة مسموحة';

  @override
  String get minAllowedBid => 'أقل مبلغ تقدر تسومه';

  @override
  String get yourBidAmount => 'مبلغ سومك';

  @override
  String bidHint(String amount) {
    return 'لازم يكون سومك أعلى من السوم الحالي بـ $amount على الأقل';
  }

  @override
  String bidTooLow(String amount) {
    return 'المبلغ أقل من المسموح. ما بنقبل سوم أقل من $amount، ارفع المبلغ وجرّب مرة ثانية';
  }

  @override
  String get bidValid => 'مبلغ صحيح · سومك رح يصير الأعلى بالمزاد';

  @override
  String get confirmBid => 'تأكيد السوم';

  @override
  String get bidCommitment =>
      'بالضغط على تأكيد السوم، أنت ملتزم بالشراء إذا رسى السوم عليك';

  @override
  String get bidThanksTitle => 'شكراً لإضافة سومك!';

  @override
  String get bidThanksBody =>
      'سومك انضاف بنجاح وصار هو الأعلى حالياً على الإعلان. رح نبلّغك فوراً إذا حدا سام أعلى منك.';

  @override
  String get yourBid => 'سومك';

  @override
  String get done => 'تمام';

  @override
  String get followAuction => 'متابعة السوم';

  @override
  String bidderAnonymous(String number) {
    return 'مزايد $number';
  }

  @override
  String rentCategory(String key) {
    String _temp0 = intl.Intl.selectLogic(key, {
      'apartment': 'شقق',
      'villa': 'فيلا',
      'land': 'أراضي',
      'chalet': 'شاليهات',
      'room': 'غرف',
      'shop': 'محلات',
      'other': 'أخرى',
    });
    return '$_temp0';
  }

  @override
  String rentDuration(String key) {
    String _temp0 = intl.Intl.selectLogic(key, {
      'daily': 'يومي',
      'monthly': 'شهري',
      'yearly': 'سنوي',
      'other': '-',
    });
    return '$_temp0';
  }

  @override
  String rentUnit(String key) {
    String _temp0 = intl.Intl.selectLogic(key, {
      'daily': 'يوم',
      'nightly': 'ليلة',
      'monthly': 'شهر',
      'yearly': 'سنة',
      'other': '-',
    });
    return '$_temp0';
  }

  @override
  String pricePer(String currency, String unit) {
    return '$currency / $unit';
  }

  @override
  String get rentalsTitle => 'الإيجار';

  @override
  String rentalsCount(int count, String formatted) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$formatted إعلان',
      few: '$formatted إعلانات',
      two: 'إعلانين',
      one: 'إعلان واحد',
      zero: 'ما في إعلانات',
    );
    return '$_temp0';
  }

  @override
  String get allRentSections => 'كل أقسام الإيجار';

  @override
  String get rentFilterTitle => 'فلتر الإيجار';

  @override
  String get rentFilterSubtitle =>
      'حدّد القسم والمدة والسعر وبنطلعلك الإيجارات';

  @override
  String get rentSections => 'أقسام الإيجار';

  @override
  String rentSectionsHint(int count) {
    return '$count أقسام · بتقدر تختار أكثر من قسم';
  }

  @override
  String get rentDurations => 'مدة الإيجار';

  @override
  String get rentDurationsHint => 'بتقدر تختار أكثر من مدة';

  @override
  String showRentalsCount(int count, String formatted) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'عرض $formatted إعلان',
      few: 'عرض $formatted إعلانات',
      two: 'عرض إعلانين',
      one: 'عرض إعلان واحد',
      zero: 'ما في نتائج',
    );
    return '$_temp0';
  }

  @override
  String get noRentalsTitle => 'ما لقينا إيجارات';

  @override
  String get rentPrice => 'سعر الإيجار';

  @override
  String rentOptionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count خيار',
      few: '$count خيارات',
      two: 'خيارين',
      one: 'خيار واحد',
    );
    return '$_temp0';
  }

  @override
  String get rentOptionsHint => 'المدد اللي حددها المعلن';

  @override
  String get amenities => 'المرافق والمزايا';

  @override
  String get rentTerms => 'شروط الإيجار';

  @override
  String get rentBadge => 'إيجار';

  @override
  String rentWhatsAppMessage(String title, String number) {
    return 'مرحبا، شفت إعلان الإيجار «$title» (#$number) على إتمام وحابب أستفسر.';
  }

  @override
  String get privateProjectsTitle => 'المشاريع الخاصة';

  @override
  String privateProjectsCount(int count, String formatted) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$formatted مشروع خاص',
      few: '$formatted مشاريع خاصة',
      two: 'مشروعين خاصين',
      one: 'مشروع خاص واحد',
      zero: 'ما في مشاريع خاصة',
    );
    return '$_temp0';
  }

  @override
  String get privateFilterTitle => 'فلتر المشاريع الخاصة';

  @override
  String showPrivateCount(int count, String formatted) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'عرض $formatted مشروع خاص',
      one: 'عرض مشروع خاص واحد',
      zero: 'ما في نتائج',
    );
    return '$_temp0';
  }

  @override
  String get soldTitle => 'تم البيع';

  @override
  String soldCount(int count, String formatted) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$formatted مشروع مباع',
      few: '$formatted مشاريع مباعة',
      two: 'مشروعين مباعين',
      one: 'مشروع مباع واحد',
      zero: 'ما في مشاريع مباعة',
    );
    return '$_temp0';
  }

  @override
  String get soldFilterTitle => 'فلتر المشاريع المباعة';

  @override
  String showSoldCount(int count, String formatted) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'عرض $formatted مشروع مباع',
      one: 'عرض مشروع مباع واحد',
      zero: 'ما في نتائج',
    );
    return '$_temp0';
  }

  @override
  String get privateBadge => 'مشروع خاص';

  @override
  String get soldBadge => 'مباع';

  @override
  String get soldSealCaption => 'SOLD · ETMAM';

  @override
  String soldPriceCaption(String currency) {
    return 'سعر البيع · $currency';
  }

  @override
  String get lockedPhotosTitle => 'الصور مقفولة';

  @override
  String get lockedPhotosBody => 'تواصل مع المعلن عشان تشوفها';

  @override
  String get projectDescription => 'وصف المشروع';

  @override
  String get rememberMe => 'تذكّرني';

  @override
  String get noAccount => 'ما عندك حساب؟  ';

  @override
  String get createNewAccountLink => 'أنشئ حساب جديد';

  @override
  String get sellerListingsTitle => 'إعلانات البائع';

  @override
  String sellerLocation(String country, String city) {
    return '$country · $city';
  }

  @override
  String ratingsCountParen(int count) {
    return '($count تقييم)';
  }

  @override
  String ratingsCount(int count) {
    return '$count تقييم';
  }

  @override
  String get statActiveListings => 'إعلان نشط';

  @override
  String get statCompletedDeals => 'صفقة تمت';

  @override
  String get statHandovers => 'تقبيل';

  @override
  String get chatWithSellerAction => 'تواصل بالشات';

  @override
  String get trustResponseRate => 'معدل الرد';

  @override
  String get trustResponseTime => 'سرعة الرد';

  @override
  String get trustIdentity => 'هوية المعلن';

  @override
  String get identityVerified => 'موثّق';

  @override
  String get identityNotVerified => 'غير موثّق';

  @override
  String get responseWithinHour => 'خلال ساعة';

  @override
  String responseWithinHours(int hours) {
    return 'خلال $hours ساعات';
  }

  @override
  String get responseWithinDay => 'خلال يوم';

  @override
  String get responseWithinDays => 'خلال أيام';

  @override
  String get aboutSeller => 'نبذة عن البائع';

  @override
  String sellerTabListings(int count) {
    return 'الإعلانات ($count)';
  }

  @override
  String sellerTabSold(int count) {
    return 'تم البيع ($count)';
  }

  @override
  String get sellerTabReviews => 'التقييمات';

  @override
  String kindCount(String label, int count) {
    return '$label ($count)';
  }

  @override
  String get sellerKindAll => 'الكل';

  @override
  String get sellerKindSale => 'بيع وتقبيل';

  @override
  String get sellerKindAuction => 'سوم';

  @override
  String get sellerKindPrivate => 'خاص';

  @override
  String get sellerKindRent => 'إيجار';

  @override
  String viewAllListings(int count) {
    return 'عرض كل الإعلانات ($count)';
  }

  @override
  String get rateSellerCta => 'قيّم تعاملك مع البائع';

  @override
  String get reportSeller => 'الإبلاغ عن البائع';

  @override
  String get reportSellerHint => 'في مشكلة أو تصرف مخالف؟ بلّغنا';

  @override
  String get sellerNoListings => 'ما في إعلانات هون لسا';

  @override
  String get sellerNoReviews => 'ما في تقييمات لسا، كون أول واحد بيقيّم';

  @override
  String sortLabel(String sort) {
    return 'ترتيب: $sort ▾';
  }

  @override
  String listingsCount(int count) {
    return '$count إعلان';
  }

  @override
  String activeListingsCount(int count) {
    return '$count إعلان نشط';
  }

  @override
  String get loadingMore => 'بيتحمّل المزيد…';

  @override
  String get follow => 'متابعة';

  @override
  String get unfollow => 'إلغاء المتابعة';

  @override
  String followingNow(String name) {
    return 'صرت تتابع $name';
  }

  @override
  String get followingNowBody => 'بيوصلك إشعار لما ينزّل مشروع جديد';

  @override
  String unfollowedSeller(String name) {
    return 'ألغيت متابعة $name';
  }

  @override
  String get undo => 'إلغاء';

  @override
  String get rateSellerTitle => 'قيّم البائع';

  @override
  String aboutDeal(String title, String number) {
    return 'عن صفقة: $title · #$number';
  }

  @override
  String get howWasDealing => 'كيف كان تعاملك؟';

  @override
  String ratingLabel(String label, int stars) {
    return '$label · $stars من 5';
  }

  @override
  String get ratingWord1 => 'سيء';

  @override
  String get ratingWord2 => 'مقبول';

  @override
  String get ratingWord3 => 'جيد';

  @override
  String get ratingWord4 => 'جيد جداً';

  @override
  String get ratingWord5 => 'ممتاز';

  @override
  String get pickStars => 'اختر عدد النجوم';

  @override
  String get whatDidYouLike => 'شو عجبك؟';

  @override
  String get tagPoliteDealing => 'تعامل راقي';

  @override
  String get tagFastReply => 'رد سريع';

  @override
  String get tagAccurateInfo => 'معلومات دقيقة';

  @override
  String get tagPunctual => 'التزام بالمواعيد';

  @override
  String get tagCompletePapers => 'أوراق مكتملة';

  @override
  String get tagOther => 'أخرى';

  @override
  String get writeComment => 'اكتب تعليقك';

  @override
  String get commentHint => 'احكِ عن تجربتك مع البائع…';

  @override
  String get sendRating => 'إرسال التقييم';

  @override
  String get ratingPublicNote => 'تقييمك بيظهر باسمك على بروفايل البائع';

  @override
  String get ratingThanksTitle => 'شكراً على تقييمك!';

  @override
  String get ratingThanksBody =>
      'تقييمك بيساعد باقي المستخدمين يتعاملوا بثقة على إتمام.';

  @override
  String get backToProfile => 'رجوع للبروفايل';

  @override
  String charsCount(int count, int max) {
    return '$count / $max';
  }

  @override
  String get shareSellerTitle => 'مشاركة بروفايل البائع';

  @override
  String get shareTelegram => 'تيليجرام';

  @override
  String get shareX => 'X';

  @override
  String get shareSnapchat => 'سناب شات';

  @override
  String get shareWhatsApp => 'واتساب';

  @override
  String get shareMore => 'المزيد';

  @override
  String get shareEmail => 'إيميل';

  @override
  String get shareInstagram => 'انستقرام';

  @override
  String get shareMessages => 'رسائل';

  @override
  String get copyLink => 'نسخ الرابط';

  @override
  String get profileLinkCopied => 'تم نسخ رابط البروفايل';

  @override
  String get profileQrTitle => 'رمز QR للبروفايل';

  @override
  String get profileQrHint => 'خليه يمسحه بالكاميرا ويفتح البروفايل مباشرة';

  @override
  String shareSellerMessage(String name, String link) {
    return 'شوف بروفايل $name على إتمام: $link';
  }

  @override
  String get shareAppUnavailable =>
      'التطبيق مش موجود على جهازك، نسخنا الرابط بداله';

  @override
  String reportChooseReason(String name) {
    return 'اختر سبب الإبلاغ عن «$name»';
  }

  @override
  String get reasonWrongInfo => 'معلومات الإعلان غير صحيحة';

  @override
  String get reasonPrepayment => 'طلب تحويل مبلغ قبل المعاينة';

  @override
  String get reasonFraud => 'احتيال أو انتحال شخصية';

  @override
  String get reasonRude => 'أسلوب تعامل غير لائق';

  @override
  String get reasonSpam => 'إعلان مكرر أو مزعج';

  @override
  String get reasonOther => 'سبب آخر';

  @override
  String get reportDetailsLabel => 'اكتب تفاصيل أكثر (اختياري)';

  @override
  String get reportDetailsHint => 'احكِ شو صار معك…';

  @override
  String get reportPrivacyNote => 'بلاغك سري، وما بنبلّغ البائع مين اللي أرسله';

  @override
  String get reportSentTitle => 'وصل بلاغك للإدارة';

  @override
  String get reportSentBody =>
      'شكراً إنك بتساعدنا نخلي إتمام آمن للجميع. فريقنا رح يراجع البلاغ خلال 24 ساعة، وبنبلّغك بالنتيجة.';

  @override
  String get reportNumber => 'رقم البلاغ';

  @override
  String get trackMyReports => 'تابع بلاغك من «بلاغاتي»';

  @override
  String get callSellerTitle => 'الاتصال بالبائع';

  @override
  String usuallyReplies(String time) {
    return 'بيرد عادةً $time';
  }

  @override
  String get copyNumber => 'نسخ الرقم';

  @override
  String get callNow => 'اتصل الآن';

  @override
  String get noPrepaymentWarning =>
      'لا تحوّل أي مبلغ قبل معاينة المشروع والتأكد من الأوراق';

  @override
  String get numberCopied => 'تم نسخ الرقم';

  @override
  String newMessagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'عندك $count رسالة جديدة',
      few: 'عندك $count رسائل جديدة',
      two: 'عندك رسالتين جديدتين',
      one: 'عندك رسالة جديدة',
      zero: 'ما في رسائل جديدة',
    );
    return '$_temp0';
  }

  @override
  String get chatSearchHint => 'ابحث بالاسم أو رقم الإعلان…';

  @override
  String get onlineNow => 'متصلين الآن';

  @override
  String get chatsAll => 'الكل';

  @override
  String get chatsUnread => 'غير مقروءة';

  @override
  String get chatsArchived => 'المؤرشفة';

  @override
  String get typingNow => 'يكتب الآن';

  @override
  String youPrefix(String text) {
    return 'أنت: $text';
  }

  @override
  String get voiceMessage => 'رسالة صوتية';

  @override
  String get photoMessage => '📷 صورة';

  @override
  String get yesterday => 'أمس';

  @override
  String get today => 'اليوم';

  @override
  String get noChats => 'ما في محادثات لسا';

  @override
  String get noChatsBody => 'ابدأ محادثة من أي إعلان أو من بروفايل البائع';

  @override
  String get noUnreadChats => 'كل رسائلك مقروءة 👌';

  @override
  String get noArchivedChats => 'ما في محادثات مؤرشفة';

  @override
  String get noChatResults => 'ما لقينا محادثات بهالبحث';

  @override
  String get startChatHint =>
      'ابدأ محادثة جديدة من صفحة أي إعلان أو بروفايل بائع';

  @override
  String lastSeenToday(String time) {
    return 'آخر ظهور اليوم $time';
  }

  @override
  String lastSeenOn(String date) {
    return 'آخر ظهور $date';
  }

  @override
  String get onlineStatus => 'متصل الآن';

  @override
  String get chatStartedAboutListing => 'بدأت محادثة جديدة عن إعلان · اليوم';

  @override
  String get viewListingArrow => 'عرض الإعلان ←';

  @override
  String get viewListingAction => 'عرض الإعلان';

  @override
  String autoWelcomeAt(String time) {
    return 'رسالة ترحيب تلقائية · $time';
  }

  @override
  String get messageHint => 'اكتب رسالتك…';

  @override
  String chatEmptyTitle(String name) {
    return 'بداية محادثتك مع $name';
  }

  @override
  String get chatEmptyBody =>
      'هاي أول محادثة بينكم. اسأله عن أي إعلان من إعلاناته، أو اتفقوا على موعد معاينة.';

  @override
  String chatTrust(String rating, String deals) {
    return 'معلن موثّق · $rating ★ · $deals صفقات';
  }

  @override
  String get chatSafety =>
      '🔒 لا تحوّل أي مبلغ قبل المعاينة والتأكد من الأوراق';

  @override
  String get quickListingAvailable => 'الإعلان لسا متاح؟';

  @override
  String get quickViewing => '📅 بدي موعد معاينة';

  @override
  String get quickMoreDetails => '💬 ممكن تفاصيل أكثر؟';

  @override
  String get quickLocation => '📍 ممكن ترسلي الموقع؟';

  @override
  String get quickYourListings => '📋 إعلاناتك المتاحة؟';

  @override
  String get quickSalam => 'السلام عليكم 👋';

  @override
  String get voiceComingSoon => 'الرسائل الصوتية قريباً';

  @override
  String get messageFailed => 'ما انبعتت · اضغط لتعيد الإرسال';

  @override
  String get menuViewProfile => 'عرض بروفايل البائع';

  @override
  String get menuSearch => 'البحث في المحادثة';

  @override
  String get menuMedia => 'الصور والروابط المرسلة';

  @override
  String get menuMute => 'كتم الإشعارات';

  @override
  String get menuPin => 'تثبيت المحادثة';

  @override
  String get menuUnpin => 'إلغاء التثبيت';

  @override
  String get menuArchive => 'أرشفة المحادثة';

  @override
  String get menuDelete => 'حذف المحادثة';

  @override
  String get menuBlock => 'حظر المستخدم';

  @override
  String get menuReport => 'الإبلاغ عن المستخدم';

  @override
  String get cancel => 'إلغاء';

  @override
  String searchResultOf(int index, int total) {
    return 'نتيجة $index من $total';
  }

  @override
  String get noSearchResults => 'ما في نتائج';

  @override
  String get mediaTitle => 'الصور والروابط';

  @override
  String withUser(String name) {
    return 'مع $name';
  }

  @override
  String mediaPhotosTab(int count) {
    return 'صور وفيديوهات ($count)';
  }

  @override
  String mediaLinksTab(int count) {
    return 'روابط ($count)';
  }

  @override
  String get thisWeek => 'هذا الأسبوع';

  @override
  String get earlier => 'أقدم';

  @override
  String get noMedia => 'ما في صور أو روابط لسا';

  @override
  String muteTitle(String name) {
    return 'كتم إشعارات $name';
  }

  @override
  String get muteSubtitle => 'ما رح توصلك إشعارات رسائله خلال هالمدة';

  @override
  String get muteHour => 'ساعة واحدة';

  @override
  String get muteEightHours => '8 ساعات';

  @override
  String get muteWeek => 'أسبوع';

  @override
  String get muteAlways => 'دائماً';

  @override
  String get muteAction => 'كتم الإشعارات';

  @override
  String get unmute => 'إلغاء الكتم';

  @override
  String get deleteChatTitle => 'حذف المحادثة؟';

  @override
  String deleteChatBody(String name) {
    return 'رح تنحذف كل الرسائل والصور من عندك بس، وما بتقدر ترجعها. $name رح تضل المحادثة عنده.';
  }

  @override
  String blockUserTitle(String name) {
    return 'حظر $name؟';
  }

  @override
  String get blockUserBody =>
      'ما رح يقدر يراسلك أو يتصل فيك، وما رح تشوف إعلاناته. بتقدر تلغي الحظر من الإعدادات بأي وقت.';

  @override
  String get chatPinned => 'تم تثبيت المحادثة';

  @override
  String get chatPinnedBody => 'بتضل فوق بقائمة الرسائل';

  @override
  String get chatUnpinned => 'ألغيت تثبيت المحادثة';

  @override
  String get chatArchived => 'تمت أرشفة المحادثة';

  @override
  String get chatArchivedBody => 'بتلاقيها بتاب «المؤرشفة»';

  @override
  String get chatMuted => 'تم كتم إشعارات المحادثة';

  @override
  String get chatMutedBody => 'ما رح توصلك إشعارات رسائله';

  @override
  String get chatUnmuted => 'رجعت إشعارات المحادثة';

  @override
  String get chatDeleted => 'تم حذف المحادثة';

  @override
  String userBlocked(String name) {
    return 'تم حظر $name';
  }

  @override
  String get userBlockedBody => 'بتقدر تلغي الحظر من الإعدادات بأي وقت';

  @override
  String get callUser => 'اتصال';

  @override
  String get sendMessage => 'إرسال';

  @override
  String get attachPhoto => 'إرفاق صورة';

  @override
  String get chatPhotoFailed => 'ما قدرنا نفتح الصورة';

  @override
  String get linkUnavailable => 'ما قدرنا نفتح الرابط';

  @override
  String newNotificationsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'عندك $count إشعار جديد',
      few: 'عندك $count إشعارات جديدة',
      two: 'عندك إشعارين جداد',
      one: 'عندك إشعار جديد',
      zero: 'ما في إشعارات جديدة',
    );
    return '$_temp0';
  }

  @override
  String get markAllRead => 'تحديد الكل كمقروء';

  @override
  String get notifTabAll => 'الكل';

  @override
  String get notifTabAuction => 'السوم';

  @override
  String get notifTabMessages => 'الرسائل';

  @override
  String get notifTabFollowing => 'المتابَعين';

  @override
  String get notifTabAccount => 'الحساب';

  @override
  String get notifRaiseBid => 'زد سومك';

  @override
  String get notifViewAuction => 'شوف السوم';

  @override
  String get notifContactSeller => 'تواصل مع البائع';

  @override
  String get noNotifications => 'ما في إشعارات هون';

  @override
  String get noNotificationsBody => 'أول ما يصير اشي جديد بتلاقيه هون';

  @override
  String get allMarkedRead => 'كل الإشعارات صارت مقروءة';

  @override
  String get notificationSettings => 'إعدادات الإشعارات';

  @override
  String get timeNow => 'الآن';

  @override
  String minutesShort(int count) {
    return '$count د';
  }

  @override
  String hoursShort(int count) {
    return '$count س';
  }

  @override
  String get followingTitle => 'المتابَعين';

  @override
  String followingSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'بتتابع $count بائع · بيوصلك إشعار لما ينزلوا إعلان جديد',
      few: 'بتتابع $count بائعين · بيوصلك إشعار لما ينزلوا إعلان جديد',
      two: 'بتتابع بائعين · بيوصلك إشعار لما ينزلوا إعلان جديد',
      one: 'بتتابع بائع واحد · بيوصلك إشعار لما ينزّل إعلان جديد',
      zero: 'لسا ما تابعت أي بائع',
    );
    return '$_temp0';
  }

  @override
  String get searchSellersHint => 'ابحث عن بائع…';

  @override
  String get sortHasNew => 'فيه جديد';

  @override
  String get sortTopRated => 'الأعلى تقييماً';

  @override
  String get followedButton => 'متابَع';

  @override
  String sellerListingsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count إعلان',
      few: '$count إعلانات',
    );
    return '$_temp0';
  }

  @override
  String newListingsBadge(int count) {
    return '$count إعلان جديد';
  }

  @override
  String unfollowTitle(String name) {
    return 'إلغاء متابعة $name؟';
  }

  @override
  String get unfollowBody =>
      'ما رح توصلك إشعارات إعلاناته الجديدة، وبتقدر ترجع تتابعه من بروفايله بأي وقت.';

  @override
  String get muteInsteadOfUnfollow => 'بدل الإلغاء: وقّف الإشعارات بس';

  @override
  String get keepFollowing => 'خليني متابع';

  @override
  String get unfollowedToastBody => 'ما رح يوصلك إشعار من إعلاناته';

  @override
  String get undoAction => 'تراجع';

  @override
  String followNotificationsOff(String name) {
    return 'وقّفنا إشعارات $name';
  }

  @override
  String followNotificationsOn(String name) {
    return 'رجعت إشعارات $name';
  }

  @override
  String get noFollowingTitle => 'لسا ما تابعت حدا';

  @override
  String get noFollowingBody =>
      'تابع البائعين اللي عاجبينك من بروفايلهم، وبيوصلك إشعار أول ما ينزلوا مشروع جديد.';

  @override
  String get browseProjects => 'تصفّح المشاريع';

  @override
  String get noFollowingResults => 'ما لقينا بائع بهالاسم';

  @override
  String get dealsSubtitle => 'كل سوماتك وإعلاناتك بمكان واحد';

  @override
  String get dealsSubtitleEmpty => 'لسا ما ضفت ولا إعلان';

  @override
  String get statMyAds => 'إعلاناتي';

  @override
  String get statReceived => 'طلبات وصلتني';

  @override
  String get statMyBids => 'مساوماتي';

  @override
  String get tabReceived => 'طلبات المساومة';

  @override
  String phaseLive(int count) {
    return 'شغّالة ($count)';
  }

  @override
  String phaseEnded(int count) {
    return 'منتهية ($count)';
  }

  @override
  String get bidOutbid => 'تم تجاوز سومك';

  @override
  String get bidLeading => 'أنت الأعلى';

  @override
  String get bidWon => 'فزت بالسوم 🎉';

  @override
  String get bidLost => 'رسى على مزايد ثاني';

  @override
  String timeLeftClock(String time) {
    return 'باقي $time';
  }

  @override
  String timeLeftDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'باقي $count يوم',
      few: 'باقي $count أيام',
      two: 'باقي يومين',
      one: 'باقي يوم',
    );
    return '$_temp0';
  }

  @override
  String timeLeftHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'باقي $count ساعة',
      few: 'باقي $count ساعات',
      two: 'باقي ساعتين',
      one: 'باقي ساعة',
    );
    return '$_temp0';
  }

  @override
  String auctionEndedAt(String date) {
    return 'انتهى السوم · $date';
  }

  @override
  String endedOn(String date) {
    return 'انتهى $date';
  }

  @override
  String get finalPrice => 'السعر النهائي';

  @override
  String get contactSellerToComplete => 'تواصل مع البائع لإتمام الصفقة';

  @override
  String get noLiveBids => 'ما عندك سوم شغّال';

  @override
  String get noEndedBids => 'ما عندك سوم منتهي';

  @override
  String get noBidsBody => 'سوم على أي مشروع من «السوم المباشر» وبيطلع هون';

  @override
  String get newBidChip => 'سوم جديد';

  @override
  String receivedBidsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count سومة',
      few: '$count سومات',
      two: 'سومتين',
      one: 'سوم واحد',
    );
    return '$_temp0';
  }

  @override
  String get openingPriceLabel => 'سعر الافتتاح';

  @override
  String viewBids(int count) {
    return 'شوف السومات ($count)';
  }

  @override
  String get acceptedBidLabel => 'السوم المقبول';

  @override
  String get buyerLabel => 'المشتري';

  @override
  String get bidsLabel => 'السومات';

  @override
  String get contactTopBidder => 'تواصل مع أعلى مزايد';

  @override
  String get endedNoSale => 'انتهى بدون بيع';

  @override
  String get noLiveAuctions => 'ما في سوم شغّال على إعلاناتك';

  @override
  String get noEndedAuctions => 'ما في سوم منتهي';

  @override
  String get noAuctionsBody =>
      'لما تعرض مشروعك بالسوم، السومات اللي بتوصلك بتطلع هون';

  @override
  String get yourAdChip => 'إعلانك';

  @override
  String get auctionLiveChip => 'السوم شغّال';

  @override
  String receivedBidsTitle(int count) {
    return 'السومات اللي وصلتك ($count)';
  }

  @override
  String get topBadge => 'الأعلى';

  @override
  String get acceptNote =>
      'لما تقبل سوم بينتهي السوم فوراً، وبيوصل إشعار للمزايد الفائز وبتكملوا الصفقة بالشات.';

  @override
  String acceptTopBid(String amount) {
    return 'قبول أعلى سوم · $amount';
  }

  @override
  String get endAuctionAction => 'إنهاء السوم';

  @override
  String get extendAuctionAction => 'تمديد السوم';

  @override
  String acceptBidTitle(String name) {
    return 'تقبل سوم $name؟';
  }

  @override
  String acceptBidCaption(int count) {
    return 'أعلى سوم من بين $count سومة';
  }

  @override
  String acceptBidBody(String name) {
    return 'بعد القبول السوم بينتهي فوراً وما بتقدر تتراجع. وبيوصل إشعار لـ$name عشان تكمّلوا الصفقة.';
  }

  @override
  String get confirmAccept => 'تأكيد القبول';

  @override
  String get acceptedTitle => 'مبروك! قبلت السوم 🎉';

  @override
  String acceptedBody(String name) {
    return 'بعتنا إشعار لـ$name، وهلأ بتقدروا تتفقوا على التفاصيل وتكمّلوا الصفقة.';
  }

  @override
  String get buyerVerified => 'المشتري · موثّق';

  @override
  String get projectLabel => 'المشروع';

  @override
  String get adNumberLabel => 'رقم الإعلان';

  @override
  String chatWithName(String name) {
    return 'تواصل مع $name بالشات';
  }

  @override
  String get backToRequests => 'رجوع لطلبات المساومة';

  @override
  String get extendTitle => 'حدّد موعد انتهاء السوم الجديد';

  @override
  String get currentEndLabel => 'الموعد الحالي:';

  @override
  String get dateLabel => 'التاريخ';

  @override
  String get timeLabel => 'الساعة';

  @override
  String get amShort => 'ص';

  @override
  String get pmShort => 'م';

  @override
  String extendSummary(String duration) {
    return 'رح تزوّد مدة السوم $duration';
  }

  @override
  String newEndAt(String date) {
    return 'بينتهي السوم الجديد: $date';
  }

  @override
  String get confirmNewEnd => 'تأكيد الموعد الجديد';

  @override
  String get extendMustBeLater => 'اختار موعد بعد الموعد الحالي';

  @override
  String durationDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count يوم',
      few: '$count أيام',
      two: 'يومين',
      one: 'يوم',
    );
    return '$_temp0';
  }

  @override
  String durationHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ساعة',
      few: '$count ساعات',
      two: 'ساعتين',
      one: 'ساعة',
    );
    return '$_temp0';
  }

  @override
  String durationMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دقيقة',
      few: '$count دقائق',
      two: 'دقيقتين',
      one: 'دقيقة',
    );
    return '$_temp0';
  }

  @override
  String get auctionExtended => 'تم تمديد السوم';

  @override
  String auctionExtendedBody(String date) {
    return 'بينتهي $date';
  }

  @override
  String get endAuctionTitle => 'متأكد بدك تنهي السوم؟';

  @override
  String endAuctionBody(int count) {
    return 'السوم رح يتسكّر بدون بيع، والـ$count سومة اللي وصلتك رح تتلغى، وبيوصل إشعار لكل المزايدين.';
  }

  @override
  String get auctionEndedToast => 'تم إنهاء السوم';

  @override
  String auctionEndedToastBody(String title) {
    return 'وصل إشعار لكل المزايدين على $title';
  }

  @override
  String get myBidHistory => 'سجل سوماتي على المشروع';

  @override
  String youAt(String time) {
    return 'أنت · $time';
  }

  @override
  String nameAt(String name, String time) {
    return '$name · $time';
  }

  @override
  String get viewFullProject => 'عرض تفاصيل المشروع كاملة';

  @override
  String raiseBidMin(String amount) {
    return 'زد سومك · أقل مبلغ $amount';
  }

  @override
  String yesterdayAt(String time) {
    return 'أمس · $time';
  }

  @override
  String adsFilterAll(int count) {
    return 'الكل ($count)';
  }

  @override
  String adsFilterActive(int count) {
    return 'نشط ($count)';
  }

  @override
  String adsFilterPaused(int count) {
    return 'موقف مؤقت ($count)';
  }

  @override
  String adsFilterReview(int count) {
    return 'قيد المراجعة ($count)';
  }

  @override
  String adsFilterClosed(int count) {
    return 'مباع / تم التأجير ($count)';
  }

  @override
  String get adStatusActive => 'نشط';

  @override
  String get adStatusPaused => 'موقف مؤقت';

  @override
  String get adStatusReview => 'قيد المراجعة';

  @override
  String get adStatusSold => 'مباع ✓';

  @override
  String get adStatusRented => 'تم التأجير ✓';

  @override
  String get adTypeSale => 'بيع وتقبيل';

  @override
  String get adTypeRent => 'إيجار';

  @override
  String adMeta(String category, String number) {
    return '$category · رقم $number';
  }

  @override
  String get priceLabel => 'السعر';

  @override
  String get rentLabel => 'الإيجار';

  @override
  String get salePriceLabel => 'سعر البيع';

  @override
  String pricePerUnit(String price, String unit) {
    return '$price / $unit';
  }

  @override
  String get markSold => 'علّم كمباع';

  @override
  String get markRented => 'علّم كمؤجّر';

  @override
  String get detailsAction => 'تفاصيل';

  @override
  String get pauseAd => 'إيقاف مؤقت';

  @override
  String get reactivateAd => 'إعادة تفعيل الإعلان';

  @override
  String get deleteAction => 'حذف';

  @override
  String get viewSaleDetails => 'عرض تفاصيل البيع';

  @override
  String get viewRentDetails => 'عرض تفاصيل التأجير';

  @override
  String get pausedNote => 'الإعلان مخفي عن المشترين لحد ما ترجع تفعّله';

  @override
  String get reviewNote => 'الإدارة بتراجع إعلانك وبينزل خلال 24 ساعة';

  @override
  String get noAdsTitle => 'لسا ما ضفت ولا إعلان';

  @override
  String get noAdsBody =>
      'عندك مشروع بدك تبيعه أو تأجره أو تعرضه بالسوم؟ ضيف إعلانك الأول وخلّي المشترين يشوفوه.';

  @override
  String get addFirstAd => 'أضف إعلانك الأول';

  @override
  String get noAdsInFilter => 'ما في إعلانات بهالحالة';

  @override
  String get adMarkedSold => 'علّمنا الإعلان كمباع 🎉';

  @override
  String get adMarkedRented => 'علّمنا الإعلان كمؤجّر 🎉';

  @override
  String get adClosedBody => 'اختفى من البحث، وبتلاقيه بـ«مباع / تم التأجير»';

  @override
  String get adPausedToast => 'وقّفنا الإعلان مؤقتاً';

  @override
  String get adReactivated => 'رجع إعلانك ظاهر للمشترين';

  @override
  String get adDeleted => 'انحذف الإعلان';

  @override
  String get adRepublished => 'انبعت إعلانك للمراجعة';

  @override
  String get deleteAdTitle => 'متأكد بدك تحذف الإعلان؟';

  @override
  String get deleteAdBody =>
      'رح ينحذف الإعلان وكل المحادثات والإحصائيات تبعه، وما بتقدر ترجعه.';

  @override
  String get deleteAdAction => 'حذف الإعلان';

  @override
  String get markSoldTitle => 'علّم الإعلان كمباع؟';

  @override
  String get markRentedTitle => 'علّم الإعلان كمؤجّر؟';

  @override
  String get markClosedBody =>
      'الإعلان رح يختفي من البحث، وبتقدر ترجع تنشره بأي وقت.';

  @override
  String yourAdBanner(String type) {
    return 'هاد إعلانك · $type';
  }

  @override
  String adStatsLine(String views, String chats, String number) {
    return '👁 $views مشاهدة · 💬 $chats محادثات · رقم $number';
  }

  @override
  String get toggleSoldTitle => 'علّم الإعلان كمباع';

  @override
  String get toggleSoldBody =>
      'لما تفعّله بيتحوّل الإعلان لـ«مباع» وبيختفي من البحث';

  @override
  String get toggleRentedTitle => 'علّم الإعلان كمؤجّر';

  @override
  String get toggleRentedBody =>
      'لما تفعّله بيتحوّل الإعلان لـ«تم التأجير» وبيختفي من البحث';

  @override
  String get editAd => 'تعديل';

  @override
  String get republishAd => 'أعد النشر';

  @override
  String get pausedBannerTitle => 'إعلانك موقف مؤقت ⏸';

  @override
  String get pausedBannerBody =>
      'الإعلان مخفي عن المشترين ومحدش بيقدر يشوفه أو يراسلك عليه، لحد ما ترجع تفعّله.';

  @override
  String get visibleToggleTitle => 'الإعلان ظاهر للمشترين';

  @override
  String get visibleToggleBody => 'فعّله عشان يرجع يطلع بالبحث';

  @override
  String get reviewBannerTitle => 'إعلانك قيد المراجعة';

  @override
  String get reviewBannerBody =>
      'الإدارة بتراجع إعلانك وبينزل للمشترين خلال 24 ساعة. رح يوصلك إشعار أول ما ينقبل.';

  @override
  String get stepSubmitted => 'تم الإرسال';

  @override
  String get stepReview => 'قيد المراجعة';

  @override
  String get stepPublished => 'نشر الإعلان';

  @override
  String get soldBannerTitle => 'تم بيع إعلانك 🎉';

  @override
  String get rentedBannerTitle => 'تم تأجير إعلانك 🎉';

  @override
  String soldBannerBody(String date) {
    return 'انباع يوم $date، والإعلان مخفي هلأ عن نتائج البحث.';
  }

  @override
  String rentedBannerBody(String date) {
    return 'تأجّر يوم $date، والإعلان مخفي هلأ عن نتائج البحث.';
  }

  @override
  String get myAuctionBanner => 'هاد إعلانك · السوم شغّال';

  @override
  String myAuctionStats(String views, String bids, String number) {
    return '👁 $views مشاهدة · 🔨 $bids سومة · رقم $number';
  }

  @override
  String get statFavorites => 'المفضلة';

  @override
  String get statMyAdsShort => 'إعلاناتي';

  @override
  String get statMyBidsShort => 'سوماتي';

  @override
  String get editProfile => 'تعديل البيانات';

  @override
  String get becomeSellerTitle => 'عندك مشروع للبيع؟';

  @override
  String get becomeSellerBody => 'نزّل إعلانك وخلّي آلاف المشترين يشوفوه';

  @override
  String get addListingShort => 'أضف إعلان';

  @override
  String get groupAccount => 'حسابي';

  @override
  String get groupActivity => 'نشاطي';

  @override
  String get groupPreferences => 'التفضيلات';

  @override
  String get groupSupport => 'الدعم';

  @override
  String get personalInfo => 'البيانات الشخصية';

  @override
  String get securitySettings => 'كلمة المرور والأمان';

  @override
  String get accountVerification => 'توثيق الحساب';

  @override
  String get notVerified => 'غير موثّق';

  @override
  String get verificationPending => 'قيد المراجعة';

  @override
  String get followingRow => 'المتابَعين';

  @override
  String get settingsLanguage => 'اللغة';

  @override
  String get countryAndCurrency => 'الدولة والعملة';

  @override
  String get appearanceSetting => 'المظهر';

  @override
  String get helpCenter => 'مركز المساعدة';

  @override
  String get contactUs => 'تواصل معنا';

  @override
  String get myReports => 'بلاغاتي';

  @override
  String get logoutAction => 'تسجيل الخروج';

  @override
  String get deleteAccountAction => 'حذف الحساب';

  @override
  String appVersion(String version) {
    return 'إتمام · الإصدار $version';
  }

  @override
  String shareAppMessage(String link) {
    return 'جرّب إتمام: فرص البيع والتقبيل بالسعودية والكويت $link';
  }

  @override
  String get bioLabel => 'نبذة عنك';

  @override
  String get saveChanges => 'حفظ التغييرات';

  @override
  String get changesSaved => 'تم حفظ التغييرات';

  @override
  String get changesSavedBody => 'بياناتك الشخصية صارت محدّثة';

  @override
  String get noChanges => 'ما غيّرت ولا اشي';

  @override
  String get cityHint => 'اختار مدينتك';

  @override
  String get currentNumber => 'رقمك الحالي';

  @override
  String get verifiedShort => 'موثّق';

  @override
  String get newNumber => 'الرقم الجديد';

  @override
  String get newNumberHelper => 'رح نرسلك رمز تحقق على الرقم الجديد';

  @override
  String get sendVerificationCode => 'إرسال رمز التحقق';

  @override
  String get codeSentTitle => 'أرسلنا رمز التحقق';

  @override
  String get codeSentBody => 'دخّل الرمز اللي وصلك على الرقم الجديد';

  @override
  String get confirmNewNumber => 'تأكيد الرقم الجديد';

  @override
  String otpSentTo(String phone) {
    return 'بعتنالك رمز من 4 أرقام على $phone';
  }

  @override
  String get phoneChanged => 'تم تغيير رقم الجوال';

  @override
  String phoneChangedBody(String phone) {
    return 'صار رقمك الجديد $phone';
  }

  @override
  String get changePasswordTitle => 'تغيير كلمة المرور';

  @override
  String get currentPasswordLabel => 'كلمة المرور الحالية';

  @override
  String get passwordRulesHelper => '8 أحرف على الأقل، وفيها حرف كبير ورقم';

  @override
  String get passwordWeak => 'لازم تكون 8 أحرف على الأقل وفيها حرف كبير ورقم';

  @override
  String get passwordMismatch => 'الكلمتين مش متطابقتين';

  @override
  String get updatePassword => 'تحديث كلمة المرور';

  @override
  String get passwordUpdated => 'تم تحديث كلمة المرور';

  @override
  String get passwordUpdatedBody => 'استخدمها بالمرة الجاية لما تسجّل دخول';

  @override
  String get protectionTitle => 'الحماية';

  @override
  String get twoFactorTitle => 'التحقق بخطوتين';

  @override
  String get twoFactorBody => 'رمز على جوالك مع كل تسجيل دخول';

  @override
  String get biometricTitle => 'الدخول بالبصمة / الوجه';

  @override
  String get biometricBody => 'افتح التطبيق بدون كلمة مرور';

  @override
  String get devicesTitle => 'الأجهزة المسجّل منها';

  @override
  String get thisDeviceActive => 'هذا الجهاز · نشط الآن';

  @override
  String lastActive(String time) {
    return 'آخر نشاط $time';
  }

  @override
  String get signOutDevice => 'تسجيل خروج';

  @override
  String deviceSignedOut(String name) {
    return 'طلع $name من حسابك';
  }

  @override
  String get verifyHeroTitle => 'وثّق حسابك وخلّي البائعين يثقوا فيك';

  @override
  String get verifyHeroBody =>
      'الحسابات الموثّقة بتاخذ ردود أسرع وأولوية بالسوم';

  @override
  String verifyProgress(int done, int total) {
    return '$done من $total';
  }

  @override
  String get stepPhoneTitle => 'رقم الجوال';

  @override
  String get stepDone => 'تم التوثيق';

  @override
  String get stepIdentityTitle => 'الهوية الوطنية / الإقامة';

  @override
  String get stepIdentityBody => 'ارفع صورة الهوية من الأمام والخلف';

  @override
  String get stepSelfieTitle => 'صورة شخصية (سيلفي)';

  @override
  String get stepSelfieBody => 'للتأكد إنك صاحب الهوية';

  @override
  String get startAction => 'ابدأ';

  @override
  String get nationalId => 'هوية وطنية';

  @override
  String get residency => 'إقامة';

  @override
  String get idNumber => 'رقم الهوية';

  @override
  String get residencyNumber => 'رقم الإقامة';

  @override
  String get idNumberHint => '10 أرقام';

  @override
  String get idNumberInvalid => 'الرقم لازم يكون 10 أرقام';

  @override
  String get idFront => 'الوجه الأمامي';

  @override
  String get idBack => 'الوجه الخلفي';

  @override
  String get uploaded => 'تم الرفع ✓';

  @override
  String get retake => 'إعادة التصوير';

  @override
  String get deleteAction2 => 'حذف';

  @override
  String captureSide(String side) {
    return 'صوّر $side أو ارفع صورة';
  }

  @override
  String get imageRules => 'JPG أو PNG · أقل من 5MB';

  @override
  String get openCamera => 'افتح الكاميرا';

  @override
  String get fromGallery => 'من المعرض';

  @override
  String get idTipCorners => 'كل زوايا الهوية باينة وواضحة';

  @override
  String get idTipGlare => 'بدون انعكاس ضوء أو فلاش';

  @override
  String get idTipValid => 'الهوية سارية المفعول';

  @override
  String get continueToSelfie => 'متابعة للسيلفي';

  @override
  String get dataEncrypted => 'بياناتك مشفّرة ومش رح تنعرض لحدا';

  @override
  String get uploadBothSides => 'ارفع الوجهين قبل ما تكمّل';

  @override
  String get selfieTitle => 'حط وجهك جوّا الإطار';

  @override
  String get selfieBody => 'بنقارن صورتك مع صورة الهوية للتأكد إنك صاحبها';

  @override
  String get faceDetected => 'تم التعرّف على الوجه';

  @override
  String get selfieTipStraight => 'وجهك مستقيم';

  @override
  String get selfieTipLight => 'إضاءة منيحة';

  @override
  String get selfieTipGlasses => 'بدون نظارات شمسية';

  @override
  String get takeSelfie => 'التقط السيلفي';

  @override
  String get sendSelfie => 'إرسال للمراجعة';

  @override
  String get verificationSentTitle => 'طلبك وصل وقيد المراجعة';

  @override
  String get verificationSentBody =>
      'رح نراجع مستنداتك خلال 24 ساعة، ورح يوصلك إشعار أول ما يتوثّق حسابك.';

  @override
  String get stepIdentityShort => 'الهوية الوطنية';

  @override
  String get backToAccount => 'تمام، رجوع لحسابي';

  @override
  String get muteNotificationsTitle => 'كتم الإشعارات';

  @override
  String get muteAllTitle => 'كتم كل الإشعارات';

  @override
  String get muteAllBody => 'ما رح يوصلك ولا إشعار من التطبيق';

  @override
  String get muteProjectsTitle => 'كتم إشعارات المشاريع';

  @override
  String get muteProjectsBody =>
      'المشاريع الجديدة وتغيّر الأسعار بالأقسام اللي بتهمك';

  @override
  String get muteFollowedTitle => 'كتم أشخاص بتتابعهم';

  @override
  String mutedCount(int muted, int total) {
    return 'مكتوم: $muted من $total';
  }

  @override
  String get appNotificationsTitle => 'إشعارات التطبيق';

  @override
  String get notifAuctionTitle => 'السوم';

  @override
  String get notifAuctionBody => 'حدا سام أعلى منك، باقي وقت قليل، فزت بالسوم';

  @override
  String get notifMessagesTitle => 'الرسائل';

  @override
  String get notifMessagesBody => 'رسالة جديدة من بائع';

  @override
  String get notifFollowingTitle => 'المتابَعين';

  @override
  String get notifFollowingBody => 'بائع بتتابعه نزّل مشروع جديد';

  @override
  String get notifMyAdsTitle => 'إعلاناتي';

  @override
  String get notifMyAdsBody => 'حد راسلك على إعلانك، انقبل إعلانك أو قرّب يخلص';

  @override
  String get notifPriceTitle => 'تنبيهات الأسعار';

  @override
  String get notifPriceBody => 'نزل سعر مشروع بالمفضلة';

  @override
  String get notifOffersTitle => 'عروض وأخبار إتمام';

  @override
  String get channelsTitle => 'قنوات التواصل';

  @override
  String get channelSms => 'رسائل SMS';

  @override
  String get channelWhatsapp => 'واتساب';

  @override
  String get dndTitle => 'وضع عدم الإزعاج';

  @override
  String get dndBody => 'كتم الإشعارات من 11:00 م لحد 7:00 ص';

  @override
  String get muteFollowedHint =>
      'اختار مين بدك تكتم إشعاراته. رح تضل متابعه وبتشوف إعلاناته، بس ما بيوصلك تنبيه.';

  @override
  String get mutedSellerBody => 'الإشعارات مكتومة';

  @override
  String get activeSellerBody => 'بيوصلك إشعار لما ينزّل مشروع';

  @override
  String get noFollowedMatch => 'ما لقينا حدا بهالاسم';

  @override
  String get arabicName => 'العربية';

  @override
  String get englishName => 'English';

  @override
  String get saveAction => 'حفظ';

  @override
  String get countryLabel => 'الدولة';

  @override
  String currencyOf(String name, String symbol) {
    return 'العملة: $name ($symbol)';
  }

  @override
  String get countryNote =>
      'الأسعار والمشاريع اللي بتشوفها بتتغير حسب الدولة المختارة';

  @override
  String get themeLight => 'فاتح';

  @override
  String get themeDark => 'داكن';

  @override
  String get themeSystem => 'تلقائي';

  @override
  String get preferenceSaved => 'تم الحفظ';

  @override
  String get helpSearchHint => 'كيف بنقدر نساعدك؟';

  @override
  String get faqTitle => 'الأسئلة الشائعة';

  @override
  String get faqAuction => 'السوم';

  @override
  String get faqContact => 'التواصل';

  @override
  String get faqSecurity => 'الأمان';

  @override
  String get faqAccount => 'الحساب';

  @override
  String get faqBuying => 'الشراء والتقبيل';

  @override
  String get faqEmpty => 'ما لقينا جواب، تواصل معنا وبنساعدك';

  @override
  String get supportHeroTitle => 'فريق إتمام جاهز يساعدك';

  @override
  String supportHours(int from, int to) {
    return 'متواجدين يومياً من $from الصبح لـ $to بالليل';
  }

  @override
  String get liveChat => 'محادثة مباشرة';

  @override
  String avgReply(int minutes) {
    return 'متوسط الرد: $minutes دقائق';
  }

  @override
  String get emailUs => 'البريد الإلكتروني';

  @override
  String lastUpdated(String date) {
    return 'آخر تحديث: $date';
  }

  @override
  String get couldNotOpen => 'ما قدرنا نفتح التطبيق';

  @override
  String get supportName => 'دعم إتمام';

  @override
  String get quickVerification => 'توثيق الحساب';

  @override
  String get quickAuctionQuestion => 'سؤال عن السوم';

  @override
  String get quickMyListing => 'مشكلة بإعلاني';

  @override
  String get quickPayment => 'مشكلة بالدفع';

  @override
  String get quickReport => 'بلاغ';

  @override
  String get logoutTitle => 'بدك تسجّل خروج؟';

  @override
  String get logoutBody => 'بتقدر ترجع تدخل بأي وقت برقم جوالك وكلمة المرور.';

  @override
  String get deleteAccountTitle => 'حذف الحساب نهائياً؟';

  @override
  String get deleteAccountBody =>
      'رح تنحذف كل بياناتك وسوماتك ورسائلك ومتابعاتك، وما في طريقة ترجعها.';

  @override
  String get deleteReasonLabel => 'ليش بدك تحذف حسابك؟ (اختياري)';

  @override
  String get deleteReasonHint => 'اختار السبب';

  @override
  String get deleteReasonNotUseful => 'ما لقيت اللي بدور عليه';

  @override
  String get deleteReasonDone => 'خلصت صفقتي';

  @override
  String get deleteReasonNotifications => 'إشعارات كثير';

  @override
  String get deleteReasonPrivacy => 'قلقان على خصوصيتي';

  @override
  String get deleteReasonOther => 'سبب ثاني';

  @override
  String get deleteAccountConfirm => 'حذف الحساب نهائياً';

  @override
  String get accountDeleted => 'انحذف حسابك';

  @override
  String get reportsAll => 'كل البلاغات';

  @override
  String get reportStatusReview => 'قيد المراجعة';

  @override
  String get reportStatusResolved => 'تم الحل';

  @override
  String get reportStatusRejected => 'مرفوض';

  @override
  String get reportFilterAll => 'الكل';

  @override
  String reportAboutChat(String name) {
    return 'بلاغ عن محادثة · $name';
  }

  @override
  String reportAboutListing(String name) {
    return 'بلاغ عن إعلان · $name';
  }

  @override
  String reportAboutSeller(String name) {
    return 'بلاغ عن بائع · $name';
  }

  @override
  String reportReasonLine(String reason) {
    return 'السبب: $reason';
  }

  @override
  String reportListingLine(String number, String reason) {
    return 'إعلان رقم $number · السبب: $reason';
  }

  @override
  String get reportDetailsAction => 'التفاصيل';

  @override
  String get noReports => 'ما عندك بلاغات';

  @override
  String get noReportsBody =>
      'لما تبلّغ عن إعلان أو بائع أو محادثة، بتتابع البلاغ من هون';

  @override
  String get reportDetailsTitle => 'تفاصيل البلاغ';

  @override
  String listingLine(String number) {
    return 'إعلان رقم $number';
  }

  @override
  String get reportType => 'نوع البلاغ';

  @override
  String get reportTypeChat => 'بلاغ عن محادثة';

  @override
  String get reportTypeListing => 'بلاغ عن إعلان';

  @override
  String get reportTypeSeller => 'بلاغ عن بائع';

  @override
  String get reasonLabel => 'السبب';

  @override
  String get sentAtLabel => 'تاريخ الإرسال';

  @override
  String get whatYouWrote => 'اللي كتبته';

  @override
  String attachmentsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count صورة مرفقات',
      few: '$count صور مرفقات',
      two: 'صورتين مرفقات',
      one: 'صورة مرفقة',
    );
    return '$_temp0';
  }

  @override
  String get reportStagesTitle => 'مراحل البلاغ';

  @override
  String get adminReplyTitle => 'ردّ إدارة إتمام';

  @override
  String actionTaken(String action) {
    return 'الإجراء: $action';
  }

  @override
  String get wasHelpful => 'كان الرد مفيد؟';

  @override
  String get helpfulYes => 'آه 👍';

  @override
  String get helpfulNo => 'لا 👎';

  @override
  String get thanksFeedback => 'شكراً على رأيك';

  @override
  String get askSupport => 'عندك سؤال؟ تواصل مع الدعم';

  @override
  String get greetingWelcome => 'أهلاً وسهلاً بك 👋';

  @override
  String verifyStepOf(int step, int total) {
    return 'خطوة $step من $total';
  }

  @override
  String reportCodeLabel(String code) {
    return 'رقم البلاغ $code';
  }

  @override
  String get addAdTitle => 'أضف إعلانك';

  @override
  String get addAdTypeQuestion => 'شو نوع الإعلان اللي بدك تنشره؟';

  @override
  String addAdStep(int step, int total) {
    return 'خطوة $step من $total';
  }

  @override
  String get addAdBack => 'رجوع';

  @override
  String get addAdTypeSale => 'بيع وتقبيل';

  @override
  String get addAdTypeSaleTag => 'مشروع عام';

  @override
  String get addAdTypeSaleBody =>
      'بيع مشروعك كامل أو تقبيله بسعر ثابت أو قابل للتفاوض';

  @override
  String get addAdTypePrivate => 'مشروع خاص';

  @override
  String get addAdTypePrivateTag => 'سرّي';

  @override
  String get addAdTypePrivateBody =>
      'اعرض مشروعك للمستثمرين الجادين بس، بدون ما تكشف كل التفاصيل';

  @override
  String get addAdTypeAuction => 'سوم';

  @override
  String get addAdTypeAuctionTag => 'مزاد';

  @override
  String get addAdTypeAuctionBody =>
      'خلّي المشترين يتنافسوا على مشروعك لحد ما يوصل لأعلى سعر';

  @override
  String get addAdTypeRent => 'إيجار';

  @override
  String get addAdTypeRentTag => 'يومي · شهري · سنوي';

  @override
  String get addAdTypeRentBody =>
      'أجّر محل، شقة، شاليه أو أرض، وانت بتحدد مدد الإيجار والأسعار';

  @override
  String get addAdChipRestaurants => 'مطاعم';

  @override
  String get addAdChipShops => 'محلات';

  @override
  String get addAdChipCompanies => 'شركات';

  @override
  String get addAdChipChat => 'تواصل بالشات';

  @override
  String get addAdChipWhatsapp => 'واتساب';

  @override
  String get addAdChipOpeningPrice => 'سعر افتتاح';

  @override
  String get addAdChipDuration => 'مدة السوم';

  @override
  String get addAdChipApartments => 'شقق';

  @override
  String get addAdChipChalets => 'شاليهات';

  @override
  String get addAdReviewNote =>
      'كل إعلان بيتراجع من الإدارة وبينزل خلال 24 ساعة';

  @override
  String get addAdContinue => 'متابعة';

  @override
  String addAdContinueWith(String name) {
    return 'متابعة · $name';
  }

  @override
  String get addAdChooseCategory => 'اختر القسم';

  @override
  String get addAdCategorySubtitleSale =>
      'بيع وتقبيل · كل قسم إله بيانات خاصة فيه';

  @override
  String get addAdCategorySubtitleAuction => 'سوم · كل قسم إله بيانات خاصة فيه';

  @override
  String get addAdCategorySubtitlePrivate => 'مشروع خاص · بيانات مختصرة وسرّية';

  @override
  String get addAdSearchCategory => 'ابحث عن قسم…';

  @override
  String get addAdNoCategory => 'ما في قسم بهالاسم';

  @override
  String addAdCategoryName(String key) {
    String _temp0 = intl.Intl.selectLogic(key, {
      'restaurant': 'مطعم',
      'cafe': 'مقهى',
      'women_salon': 'صالون كوافير نساء',
      'men_salon': 'صالون كوافير رجال',
      'company': 'شركة',
      'factory': 'مصنع',
      'shop': 'محل',
      'jewelry': 'مجوهرات',
      'chalet': 'شاليه',
      'project': 'مشروع',
      'bakery': 'مخبز',
      'kitchen': 'مطبخ',
      'central_kitchen': 'مطبخ مركزي',
      'platform': 'منصة إلكترونية',
      'gym': 'نادي رياضي',
      'flowers': 'ورد',
      'perfumes': 'عطور وبخور',
      'office': 'مكتب',
      'clinic': 'عيادة طبية',
      'license': 'رخصة تجارية',
      'juice': 'عصائر',
      'vacant_shop': 'خلو',
      'clothes': 'ملابس',
      'grocery': 'بقالة',
      'sweets': 'حلويات',
      'car_wash': 'غسيل سيارات',
      'contracting': 'مقاولات',
      'carpentry': 'منجرة',
      'health_institute': 'معهد صحي',
      'produce': 'خضار وفواكه',
      'refreshments': 'مرطبات',
      'cars': 'سيارات',
      'electronics': 'أجهزة إلكترونية',
      'animals': 'حيوانات',
      'distinctive_plates': 'لوحة مميزة',
      'other': 'أخرى',
    });
    return '$_temp0';
  }

  @override
  String addAdRentType(String key) {
    String _temp0 = intl.Intl.selectLogic(key, {
      'apartment': 'شقة',
      'villa': 'فيلا',
      'land': 'أرض',
      'chalet': 'شاليه',
      'room': 'غرفة',
      'other': 'محل',
    });
    return '$_temp0';
  }

  @override
  String get addAdRentTypeTitle => 'نوع العقار';

  @override
  String get addAdRentNote =>
      'إنت بتحدد مدد الإيجار (يومي · شهري · سنوي) وسعر كل مدة';

  @override
  String addAdSaleHeader(String name) {
    return 'بيانات الإعلان · $name';
  }

  @override
  String addAdAuctionHeader(String name) {
    return 'بيانات السوم · $name';
  }

  @override
  String addAdPrivateHeader(String name) {
    return 'مشروع خاص · $name';
  }

  @override
  String addAdRentHeader(String name) {
    return 'بيانات الإيجار · $name';
  }

  @override
  String get addAdProjectPhotos => 'صور المشروع';

  @override
  String get addAdPropertyPhotos => 'صور العقار';

  @override
  String addAdPhotosLimit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'حتى $count صورة',
      few: 'حتى $count صور',
      two: 'حتى صورتين',
      one: 'حتى صورة وحدة',
    );
    return '$_temp0';
  }

  @override
  String get addAdAddPhotos => 'أضف صور';

  @override
  String get addAdPhotosFooter =>
      'أول صورة بتكون صورة الغلاف · اسحب الصور لترتيبها';

  @override
  String get addAdCover => 'الغلاف';

  @override
  String get addAdRemove => 'حذف';

  @override
  String get addAdChange => 'تغيير';

  @override
  String get addAdBasicInfo => 'المعلومات الأساسية';

  @override
  String get addAdAdTitle => 'عنوان الإعلان';

  @override
  String get addAdShortDescription => 'وصف مختصر';

  @override
  String addAdExample(String text) {
    return 'مثال: $text';
  }

  @override
  String get addAdCountry => 'الدولة';

  @override
  String get addAdCity => 'المدينة';

  @override
  String get addAdChoose => 'اختار';

  @override
  String get addAdAddress => 'الحي والشارع';

  @override
  String get addAdDistrict => 'الحي';

  @override
  String get addAdRequired => 'هاي الخانة مطلوبة';

  @override
  String addAdCounter(int count, int max) {
    return '$count / $max';
  }

  @override
  String get addAdPrice => 'السعر';

  @override
  String get addAdAskingPrice => 'السعر المطلوب';

  @override
  String get addAdNegotiable => 'السعر قابل للتفاوض';

  @override
  String get addAdShareTitle => 'نسبة الحصة المعروضة';

  @override
  String get addAdShareFull => '100% · بيع كامل';

  @override
  String get addAdSharePartial => 'حصة جزئية';

  @override
  String get addAdShareQuestion => 'قديش النسبة اللي بدك تبيعها؟';

  @override
  String addAdShareNote(int percent, int remaining) {
    return 'المشتري رح يشتري $percent% من المشروع، وإنت بتضل شريك بـ $remaining%';
  }

  @override
  String get addAdCategoryData => 'بيانات خاصة بالقسم';

  @override
  String get addAdTypeData => 'بيانات خاصة بالنوع';

  @override
  String get addAdProjectStatus => 'حالة المشروع';

  @override
  String get addAdProjectStage => 'مرحلة المشروع';

  @override
  String get addAdOwnership => 'الملكية والإيجار';

  @override
  String get addAdOwnershipQuestion => 'المكان ملك ولا إيجار؟';

  @override
  String get addAdOwned => 'ملك';

  @override
  String get addAdLeased => 'إيجار';

  @override
  String get addAdLeaseExpired => 'إيجار منتهي';

  @override
  String get addAdDeedAvailable => 'صك الملكية متوفر وباسم البائع';

  @override
  String get addAdOwnedNote =>
      'المكان ملك · ما في إيجار سنوي على المشتري، والملكية بتنتقل مع الصفقة';

  @override
  String get addAdAnnualRent => 'الإيجار السنوي';

  @override
  String get addAdLeaseRemaining => 'مدة العقد المتبقية';

  @override
  String get addAdLeaseRemainingHint => '6 سنوات';

  @override
  String get addAdLeaseEnd => 'تاريخ انتهاء الإيجار السنوي';

  @override
  String get addAdLastAnnualRent => 'قيمة الإيجار السنوي (آخر عقد)';

  @override
  String get addAdContractEnd => 'تاريخ انتهاء العقد';

  @override
  String get addAdExpiredNote =>
      'العقد منتهي · المشتري بيجدد العقد مع المالك بنفس قيمة الإيجار أو حسب الاتفاق';

  @override
  String get addAdPickDate => 'اختر التاريخ';

  @override
  String get addAdFullDescriptionTitle => 'الوصف الكامل';

  @override
  String get addAdFullDescriptionProject => 'اكتب وصف كامل للمشروع';

  @override
  String get addAdFullDescription => 'اكتب وصف كامل';

  @override
  String get addAdDescriptionHintSale =>
      'احكي عن الموقع، الزبائن، التشطيب، العمالة، وأي إشي بيهم المشتري…';

  @override
  String get addAdDescriptionHintAuction =>
      'احكي عن الموقع، الزبائن، التشطيب، العمالة، وأي إشي بيهم المزايدين…';

  @override
  String get addAdDescriptionHintRent =>
      'احكي عن العقار، الحي، التشطيب، والخدمات القريبة…';

  @override
  String get addAdIncludes => 'يشمل البيع';

  @override
  String get addAdIncludesHint => 'اختار كل اللي داخل بالصفقة';

  @override
  String get addAdAddItem => 'أضف عنصر';

  @override
  String get addAdAmenities => 'المرافق والمزايا';

  @override
  String get addAdAmenitiesHint => 'اختار كل اللي متوفر';

  @override
  String get addAdAddFeature => 'أضف ميزة';

  @override
  String get addAdOptionHint => 'اكتب اسم العنصر';

  @override
  String get addAdAddAction => 'إضافة';

  @override
  String get addAdSaleReason => 'سبب البيع';

  @override
  String get addAdSaleReasonQuestion => 'ليش بدك تبيع؟';

  @override
  String get addAdLicenses => 'التراخيص';

  @override
  String get addAdLicensesHint => 'فعّل الساري وحدد تاريخ انتهائه';

  @override
  String addAdLicense(String key) {
    String _temp0 = intl.Intl.selectLogic(key, {
      'commercial_register': 'السجل التجاري',
      'municipality': 'رخصة البلدية',
      'civil_defense': 'ترخيص الدفاع المدني',
      'other': 'الشهادة الصحية',
    });
    return '$_temp0';
  }

  @override
  String get addAdPickExpiry => 'اختار تاريخ الانتهاء ▾';

  @override
  String addAdExpiresOn(String date) {
    return 'ساري لحد $date ▾';
  }

  @override
  String get addAdNotValid => 'غير ساري';

  @override
  String get addAdLicenseExpiry => 'تاريخ انتهاء الترخيص';

  @override
  String addAdQuickPick(String key) {
    String _temp0 = intl.Intl.selectLogic(key, {
      'sixMonths': 'بعد 6 أشهر',
      'year': 'بعد سنة',
      'twoYears': 'بعد سنتين',
      'other': 'بعد 3 سنين',
    });
    return '$_temp0';
  }

  @override
  String addAdValidForMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'الترخيص ساري لمدة $count شهر من اليوم',
      few: 'الترخيص ساري لمدة $count أشهر من اليوم',
      two: 'الترخيص ساري لمدة شهرين من اليوم',
      one: 'الترخيص ساري لمدة شهر من اليوم',
      zero: 'الترخيص بينتهي هالشهر',
    );
    return '$_temp0';
  }

  @override
  String addAdValidForYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'الترخيص ساري لمدة $count سنة من اليوم',
      few: 'الترخيص ساري لمدة $count سنين من اليوم',
      two: 'الترخيص ساري لمدة سنتين من اليوم',
      one: 'الترخيص ساري لمدة سنة من اليوم',
    );
    return '$_temp0';
  }

  @override
  String get addAdConfirmDate => 'تأكيد التاريخ';

  @override
  String get addAdDocuments => 'المستندات';

  @override
  String get addAdDocumentsHintSale => 'اختياري · بتزيد ثقة المشتري';

  @override
  String get addAdDocumentsHintAuction => 'اختياري · بتزيد ثقة المزايدين';

  @override
  String get addAdDocumentsTitle => 'ارفع السجل، الرخص، عقد الإيجار';

  @override
  String get addAdDocumentsSubtitle => 'PDF أو صور · حتى 10MB للملف';

  @override
  String get addAdFileTooLarge => 'الملف أكبر من 10MB';

  @override
  String get addAdMapTitle => 'الموقع على الخريطة';

  @override
  String get addAdMapCaptionProject => 'حرّك الخريطة وحدد موقع المشروع بالزبط';

  @override
  String get addAdMapCaptionProperty => 'حرّك الخريطة وحدد موقع العقار بالزبط';

  @override
  String get addAdAuctionSettings => 'إعدادات السوم';

  @override
  String get addAdAuctionSettingsHint => 'بتتحدد مرة وحدة';

  @override
  String get addAdOpeningPrice => 'سعر الافتتاح';

  @override
  String get addAdOpeningPriceHelper => 'أول سوم بيبدأ من هالسعر';

  @override
  String get addAdMinIncrement => 'أقل زيادة';

  @override
  String get addAdReservePrice => 'أقل سعر للبيع';

  @override
  String get addAdReservePriceHint => 'اختياري · مخفي';

  @override
  String get addAdAuctionDuration => 'مدة السوم';

  @override
  String get addAdDuration24h => '24 ساعة';

  @override
  String addAdDurationDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count يوم',
      few: '$count أيام',
      two: 'يومين',
      one: 'يوم',
    );
    return '$_temp0';
  }

  @override
  String get addAdStartsAt => 'بيبدأ';

  @override
  String get addAdEndsAt => 'بينتهي';

  @override
  String get addAdToday => 'اليوم';

  @override
  String get addAdAntiSnipe =>
      'أي سوم بآخر 5 دقايق بيمدّد السوم 5 دقايق تلقائياً، عشان الكل ياخد فرصته';

  @override
  String get addAdAuctionEndTitle => 'متى بينتهي السوم؟';

  @override
  String get addAdAuctionStartTitle => 'متى بيبدأ السوم؟';

  @override
  String get addAdHour => 'ساعة';

  @override
  String get addAdMinute => 'دقيقة';

  @override
  String addAdAuctionLength(String duration) {
    return 'مدة السوم: $duration';
  }

  @override
  String addAdAuctionWindow(String start, String end) {
    return 'بيبدأ $start · بينتهي $end';
  }

  @override
  String get addAdAuctionStartPast => 'البداية لازم تكون من هلأ ولقدّام';

  @override
  String get addAdAuctionEndBeforeStart => 'النهاية لازم تكون بعد البداية';

  @override
  String get addAdConfirmTime => 'تأكيد الموعد';

  @override
  String get addAdPrivateBannerTitle => 'إعلان سرّي';

  @override
  String get addAdPrivateBannerBody =>
      'بنعرض بس الاسم والقسم والسعر والمدينة، وباقي التفاصيل بتشاركها إنت بالشات مع المهتمين';

  @override
  String get addAdProjectData => 'بيانات المشروع';

  @override
  String get addAdProjectName => 'اسم المشروع';

  @override
  String get addAdCategory => 'القسم';

  @override
  String get addAdLocation => 'الموقع';

  @override
  String get addAdLocationCityOnly => 'بالمدينة بس · بدون عنوان دقيق';

  @override
  String get addAdContact => 'طريقة التواصل';

  @override
  String get addAdContactHint => 'اختار وحدة على الأقل';

  @override
  String get addAdContactChat => 'شات داخل التطبيق';

  @override
  String get addAdContactChatHint => 'بيوصلك إشعار مع كل رسالة';

  @override
  String get addAdContactWhatsapp => 'واتساب';

  @override
  String get addAdWhatsappNumber => 'رقم الواتساب';

  @override
  String get addAdInvalidPhone => 'الرقم ناقص';

  @override
  String get addAdContactRequired => 'اختار طريقة تواصل وحدة على الأقل';

  @override
  String get addAdCoverTitle => 'صورة الغلاف';

  @override
  String get addAdCoverHint => 'اختياري · بتظهر مموّهة';

  @override
  String get addAdCoverUpload => 'ارفع صورة وحدة للمشروع';

  @override
  String get addAdCoverUploadHint =>
      'ما بتبيّن واضحة إلا للي بتوافق إنه يشوفها';

  @override
  String get addAdAvailability => 'متى متاح؟';

  @override
  String addAdAvailableNow(String key) {
    String _temp0 = intl.Intl.selectLogic(key, {
      'apartment': 'متاحة فوراً',
      'other': 'متاح فوراً',
    });
    return '$_temp0';
  }

  @override
  String get addAdAvailableFrom => 'من تاريخ محدد';

  @override
  String get addAdAvailableDate => 'متاح من';

  @override
  String get addAdRentPeriods => 'مدد الإيجار والأسعار';

  @override
  String get addAdRentPeriodsHint => 'فعّل المدد اللي بتناسبك';

  @override
  String addAdRentPeriod(String key) {
    String _temp0 = intl.Intl.selectLogic(key, {
      'daily': 'إيجار يومي',
      'weekly': 'إيجار أسبوعي',
      'monthly': 'إيجار شهري',
      'other': 'إيجار سنوي',
    });
    return '$_temp0';
  }

  @override
  String addAdPeriodUnit(String key) {
    String _temp0 = intl.Intl.selectLogic(key, {
      'daily': 'ليلة',
      'weekly': 'أسبوع',
      'monthly': 'شهر',
      'other': 'سنة',
    });
    return '$_temp0';
  }

  @override
  String addAdPeriodPrice(String unit) {
    return 'السعر لكل $unit';
  }

  @override
  String get addAdPeriodRequired => 'فعّل مدة إيجار وحدة على الأقل';

  @override
  String get addAdRentTerms => 'شروط الإيجار';

  @override
  String get addAdContinueToReview => 'متابعة للمراجعة';

  @override
  String get addAdSaveDraft => 'حفظ كمسودة';

  @override
  String get addAdMissingFields => 'في خانات مطلوبة لسا فاضية';

  @override
  String get addAdSubmitFailed => 'ما زبط، جرّب كمان مرة';

  @override
  String get addAdSubmittedTitle => 'وصل إعلانك للمراجعة';

  @override
  String addAdSubmittedBody(int number) {
    return 'إعلان رقم #$number · كل إعلان بيتراجع من الإدارة وبينزل خلال 24 ساعة';
  }

  @override
  String get addAdGoToMyAds => 'إعلاناتي';

  @override
  String get addAdDraftSaved => 'انحفظ الإعلان كمسودة';

  @override
  String get addAdDraftSavedHint => 'بتلاقيه بإعلاناتي وبتقدر تكمّله بأي وقت';

  @override
  String get addAdLoadFailed => 'ما قدرنا نجيب بيانات القسم';

  @override
  String get tradeTitle => 'الوكالات والتوزيع';

  @override
  String get tradeSubtitle => 'وكالات حصرية، موزعين، ومنتجات بالجملة';

  @override
  String get tradeTabAgencies => 'الوكالات';

  @override
  String get tradeTabDistributors => 'الموزعين';

  @override
  String get tradeTabProducts => 'المنتجات';

  @override
  String get tradeSearchAgencies => 'ابحث باسم الوكالة أو الماركة…';

  @override
  String get tradeSearchDistributors => 'ابحث باسم الموزّع أو المنطقة…';

  @override
  String get tradeSearchProducts => 'ابحث عن منتج للجملة…';

  @override
  String tradeAgenciesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'وكالة متاحة',
      few: 'وكالات متاحة',
    );
    return '$_temp0';
  }

  @override
  String tradeDistributorsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'موزّع متاح',
      few: 'موزّعين متاحين',
    );
    return '$_temp0';
  }

  @override
  String tradeProductsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'منتج متاح',
      few: 'منتجات متاحة',
    );
    return '$_temp0';
  }

  @override
  String get tradeEmptyTitle => 'ما لقينا نتائج';

  @override
  String get tradeEmptyBody => 'جرّب كلمة تانية أو امسح الفلتر';

  @override
  String get tradeDetails => 'التفاصيل';

  @override
  String get tradeContactAgent => 'تواصل مع الوكيل';

  @override
  String get tradeContactDistributor => 'تواصل مع الموزّع';

  @override
  String get tradeRequestQuote => 'اطلب عرض سعر';

  @override
  String get tradeChatContact => 'تواصل شات';

  @override
  String get tradeVerified => 'موثّق';

  @override
  String get tradeNew => 'جديد';

  @override
  String get tradeWholesale => 'جملة';

  @override
  String get agencyExclusive => 'حصرية';

  @override
  String get agencyNonExclusive => 'غير حصرية';

  @override
  String get tradeCoverageArea => 'منطقة التغطية';

  @override
  String get tradeAgencyType => 'نوع الوكالة';

  @override
  String get tradeCoverage => 'التغطية';

  @override
  String get tradeFleet => 'الأسطول';

  @override
  String get tradeSalesPoints => 'نقاط البيع';

  @override
  String tradeFleetShort(int count) {
    return '$count سيارة';
  }

  @override
  String tradeMinOrderShort(String amount) {
    return 'أقل طلب: $amount';
  }

  @override
  String get tradeMinOrder => 'أقل طلب';

  @override
  String get tradeWholesalePrice => 'سعر الجملة';

  @override
  String get tradeShortDescription => 'وصف مختصر';

  @override
  String get tradeFromAdvertiser => 'من المعلن';

  @override
  String get tradeAgencyInfo => 'بيانات الوكالة';

  @override
  String get tradeAgencyName => 'اسم الوكالة';

  @override
  String get tradeCompanyOwner => 'اسم الشركة / المالك';

  @override
  String get tradeAgencyCategory => 'قسم الوكالة';

  @override
  String get tradeAgencyCategoryHint => 'اختر قسم الوكالة اللي بتدوّر عليها';

  @override
  String get tradeLocation => 'الموقع الجغرافي';

  @override
  String get tradeRequiredCoverage => 'منطقة التغطية المطلوبة';

  @override
  String get tradeRequiredCapital => 'رأس المال المطلوب';

  @override
  String tradeFrom(String amount) {
    return 'من $amount';
  }

  @override
  String get tradeDistributorInfo => 'بيانات الموزّع';

  @override
  String get tradeDistributorName => 'اسم الموزّع';

  @override
  String get tradeDistributionType => 'نوع التوزيع';

  @override
  String get tradeDistributionCategory => 'قسم التوزيع';

  @override
  String get tradeDistributionCategoryHint =>
      'اختر قسم التوزيع اللي بتدوّر عليه';

  @override
  String get tradeCoverageAreas => 'مناطق التغطية';

  @override
  String get tradeFleetLong => 'أسطول التوزيع';

  @override
  String tradeFleetValue(int count) {
    return '$count سيارة توزيع';
  }

  @override
  String tradeSalesPointsValue(int count) {
    return '+$count نقطة بيع';
  }

  @override
  String get tradeFoundedYear => 'سنة التأسيس';

  @override
  String tradeDistributorSince(String kind, String year) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'approved': 'موزّع معتمد · منذ $year',
      'other': 'موزّع · منذ $year',
    });
    return '$_temp0';
  }

  @override
  String get tradeProductInfo => 'بيانات المنتج';

  @override
  String get tradeProductName => 'اسم المنتج';

  @override
  String get tradeSupplier => 'المورّد / المصنع';

  @override
  String get tradeProductsCategory => 'قسم المنتجات';

  @override
  String get tradeProductsCategoryHint => 'اختر قسم المنتجات اللي بتدوّر عليها';

  @override
  String get tradePackContent => 'محتوى الكرتون';

  @override
  String get tradeMinOrderQuantity => 'أقل كمية للطلب';

  @override
  String get tradeDelivery => 'التوصيل';

  @override
  String get tradePreparation => 'مدة التجهيز';

  @override
  String get tradeFilterAgencies => 'فلترة الوكالات';

  @override
  String get tradeFilterAgenciesHint =>
      'اختر الدولة والمدينة وقسم الوكالة اللي بتدوّر عليها';

  @override
  String get tradeFilterDistributors => 'فلترة الموزعين';

  @override
  String get tradeFilterDistributorsHint =>
      'اختر الدولة والمدينة وقسم التوزيع اللي بتدوّر عليه';

  @override
  String get tradeFilterProducts => 'فلترة المنتجات';

  @override
  String get tradeFilterProductsHint =>
      'اختر الدولة والمدينة وقسم المنتجات اللي بتدوّر عليها';

  @override
  String get tradeShowAgencies => 'عرض الوكالات';

  @override
  String get tradeShowDistributors => 'عرض الموزعين';

  @override
  String get tradeShowProducts => 'عرض المنتجات';

  @override
  String get tradeAllCountries => 'كل الدول';

  @override
  String get tradeAll => 'الكل';

  @override
  String get tradeConfirmCategory => 'تأكيد القسم';

  @override
  String tradeWhatsAppMessage(String title) {
    return 'مرحبا، شفت إعلانك «$title» على إتمام وحابب أستفسر عنه';
  }

  @override
  String tradeCategory(String key) {
    String _temp0 = intl.Intl.selectLogic(key, {
      'restaurants_cafes': 'المطاعم والكافيهات',
      'food_beverages': 'الأغذية والمشروبات',
      'cosmetics_care': 'مستحضرات التجميل والعناية',
      'cleaning_paper': 'المنظفات والورقيات',
      'baby_products': 'منتجات الأطفال',
      'medical_pharma': 'المستلزمات الطبية والصيدلانية',
      'building_decor': 'مواد البناء والديكور',
      'clothing_fashion': 'الملابس والأزياء',
      'electronics': 'الإلكترونيات والأجهزة',
      'plastic_packaging': 'البلاستيك والتغليف',
      'furniture': 'الأثاث والمفروشات',
      'cars_parts': 'السيارات وقطع الغيار',
      'sweets_biscuits': 'الحلويات والبسكويت',
      'chips_snacks': 'الشيبس والسناكات',
      'dairy_chilled': 'الألبان والمبردات',
      'beverages_water': 'المشروبات والمياه',
      'staple_foods': 'المواد الغذائية الأساسية (التموينات)',
      'frozen_meat': 'المجمدات واللحوم',
      'bakery_ready': 'المخبوزات والمعجنات الجاهزة',
      'perfumes_cosmetics': 'العطور ومستحضرات التجميل',
      'diapers_care': 'الحفاضات ومنتجات العناية',
      'shop_packaging': 'مواد التغليف للمحلات',
      'coffee_tea_dates': 'القهوة والشاي والتمور',
      'medical_supplies': 'المستلزمات الطبية',
      'grocery_supplies': 'مستلزمات البقالات والسوبرماركت',
      'car_parts_oils': 'قطع غيار وزيوت السيارات',
      'phone_accessories': 'إكسسوارات الجوالات',
      'light_building_tools': 'مواد البناء والأدوات الخفيفة',
      'other': 'أخرى',
    });
    return '$_temp0';
  }

  @override
  String distributionType(String key) {
    String _temp0 = intl.Intl.selectLogic(key, {
      'exclusive': 'موزّع حصري',
      'non_exclusive': 'موزّع غير حصري',
      'wholesale': 'موزّع جملة',
      'retail': 'موزّع تجزئة / تغطية مباشرة',
      'other': 'موزّع',
    });
    return '$_temp0';
  }

  @override
  String get industryTitle => 'الصناعات والمنتجات السعودية';

  @override
  String get industrySubtitle => 'مصانع ومنتجات سعودية بتورّد للكويت';

  @override
  String get industrySearchHint => 'ابحث عن مصنع أو منتج سعودي…';

  @override
  String get industryChannelTitle => 'من المصنع السعودي للتاجر الكويتي';

  @override
  String get industryChannelBody => 'تواصل مع المصنع مباشرة';

  @override
  String industryFactoriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'مصنع سعودي',
      few: 'مصانع سعودية',
    );
    return '$_temp0';
  }

  @override
  String get industryEmptyTitle => 'ما لقينا مصانع';

  @override
  String get industryMadeInSaudi => 'صنع في السعودية';

  @override
  String get industrySuppliesKuwait => 'يورّد للكويت';

  @override
  String industryFactoryLocation(String city) {
    return 'مصنع · $city';
  }

  @override
  String industryVerifiedFactory(String location) {
    return 'مصنع موثّق · $location';
  }

  @override
  String get industryAbout => 'وصف المصنع';

  @override
  String get industryInfo => 'معلومات المصنع';

  @override
  String get industryFactoryName => 'اسم المصنع';

  @override
  String get industryTypeHint => 'اختر نوع الصناعة اللي بتدوّر عليها';

  @override
  String get industryAll => 'كل الصناعات';

  @override
  String get industryConfirm => 'تأكيد الصناعة';

  @override
  String get industryPlace => 'مكانه';

  @override
  String get industrySells => 'شو بيبيع';

  @override
  String get industryLeadTime => 'مدة التوريد للكويت';

  @override
  String get industryFilterTitle => 'فلترة المصانع';

  @override
  String get industryFilterHint =>
      'اختر مدينة المصنع ونوع الصناعة اللي بتدوّر عليها';

  @override
  String get industryOrigin => 'بلد المنشأ';

  @override
  String get industryOriginValue => 'السعودية · صناعة سعودية';

  @override
  String get industryFactoryCity => 'مدينة المصنع';

  @override
  String get industryShowFactories => 'عرض المصانع';

  @override
  String industryName(String key) {
    String _temp0 = intl.Intl.selectLogic(key, {
      'water_beverages': 'المياه والمشروبات',
      'food': 'الصناعات الغذائية',
      'dates': 'التمور ومنتجاتها',
      'dairy': 'الألبان ومنتجاتها',
      'plastic_packaging': 'البلاستيك والتغليف',
      'paper_cleaning': 'الورقيات والمنظفات',
      'chemicals': 'الصناعات الكيماوية',
      'building_materials': 'مواد البناء',
      'perfumes_cosmetics': 'العطور ومستحضرات التجميل',
      'pharma': 'الأدوية والمستلزمات الطبية',
      'metals': 'المعادن والحديد',
      'furniture_wood': 'الأثاث والأخشاب',
      'electronics': 'الأجهزة والإلكترونيات',
      'textiles': 'الملابس والمنسوجات',
      'agriculture': 'الصناعات الزراعية والأعلاف',
      'car_parts': 'قطع غيار السيارات',
      'other': 'أخرى',
    });
    return '$_temp0';
  }

  @override
  String homeBusinessBadge(String kind, String name) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'agency': 'حساب وكالة',
      'distributor': 'حساب موزّع',
      'products': 'حساب منتجات',
      'factory': 'حساب مصنع',
      'other': 'حساب تجاري',
    });
    return '$_temp0 · $name';
  }

  @override
  String addAdBusinessTitle(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'agency': 'وكالة',
      'distributor': 'موزّع',
      'products': 'أضف المنتج',
      'factory': 'أضف مصنعك',
      'other': 'إعلان تجاري',
    });
    return '$_temp0';
  }

  @override
  String addAdBusinessTag(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'agency': 'عرض وكالة',
      'distributor': 'عرض موزّع',
      'products': 'عرض منتج',
      'factory': 'عرض مصنع',
      'other': 'عرض تجاري',
    });
    return '$_temp0';
  }

  @override
  String addAdBusinessBody(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'agency': 'اعرض وكالتك وخلّي التجار المهتمين يتواصلوا معك',
      'distributor':
          'اعرض خدمات التوزيع تبعتك وخلّي الوكالات والمصانع يتواصلوا معك',
      'products': 'اعرض منتجاتك بالجملة وخلّي التجار والموزعين يتواصلوا معك',
      'factory': 'اعرض مصنعك ومنتجاتك للتجار بالكويت',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String businessAdTitle(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'agency': 'إضافة وكالة',
      'distributor': 'إضافة موزّع',
      'products': 'إضافة منتج',
      'factory': 'إضافة مصنع',
      'other': 'إضافة إعلان',
    });
    return '$_temp0';
  }

  @override
  String businessAdSubtitle(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'agency': 'اعرض وكالتك للتجار المهتمين',
      'distributor': 'اعرض خدمات التوزيع للمصانع والوكالات',
      'products': 'اعرض منتجاتك بالجملة للتجار والموزعين',
      'factory': 'اعرض مصنعك للتجار بالكويت',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get businessAdAgencyPhoto => 'صورة الوكالة';

  @override
  String get businessAdAgencyPhotoHint => 'بتظهر ع كارد الوكالة';

  @override
  String get businessAdUploadAgency => 'ارفع صور الوكالة';

  @override
  String get businessAdUploadHint => 'لحد 6 صور · JPG أو PNG';

  @override
  String get businessAdAgencyInfo => 'معلومات الوكالة';

  @override
  String get businessAdAgencyNameHint => 'مثال: وكالة حفاضات ومناديل أطفال';

  @override
  String get businessAdCompanyName => 'اسم المؤسسة أو الشركة';

  @override
  String get businessAdFromAccount => 'من بيانات حسابك';

  @override
  String get businessAdAgencyDescriptionHint =>
      'مثال: حفاضات ومناديل أطفال بكل المقاسات، والمطلوب وكيل عنده مستودع ونقاط بيع.';

  @override
  String get businessAdCoverageHint => 'مثال: منطقة الرياض';

  @override
  String get businessAdDistributorInfo => 'معلومات الموزّع';

  @override
  String get businessAdDistributorNameHint => 'مثال: شركة الساحل للتوزيع';

  @override
  String get businessAdDescription => 'وصف';

  @override
  String get businessAdDistributorDescriptionHint =>
      'مثال: بنوزّع مواد غذائية ومنظفات ع البقالات والسوبرماركت بالرياض والقصيم.';

  @override
  String get businessAdPhoto => 'صورة';

  @override
  String get businessAdFleetPhotoHint => 'صورة الأسطول أو المستودع';

  @override
  String get businessAdUploadDistributor => 'ارفع صور الموزّع';

  @override
  String get businessAdDistributionData => 'بيانات التوزيع';

  @override
  String get businessAdSector => 'القطاع';

  @override
  String get businessAdLocationCoverage => 'الموقع والتغطية';

  @override
  String get businessAdRegionsHelper => 'بتقدر تختار أكثر من منطقة';

  @override
  String get businessAdFleetCount => 'عدد أسطول التوزيع';

  @override
  String get businessAdSalesPointsCount => 'عدد نقاط البيع';

  @override
  String get businessAdCarUnit => 'سيارة';

  @override
  String get businessAdPointUnit => 'نقطة';

  @override
  String get businessAdTypeRequired => 'اختر نوع التوزيع';

  @override
  String get businessAdFactoryNameHint => 'مثال: مصنع مياه نبع الجنوب';

  @override
  String get businessAdSellsHint =>
      'مثال: مياه شرب معبأة، مياه قلوية، جالونات مياه';

  @override
  String get businessAdFactoryPhoto => 'صورة المصنع';

  @override
  String get businessAdFactoryPhotoHint => 'بتظهر ع كارد المصنع';

  @override
  String get businessAdUploadFactory => 'ارفع صور المصنع والمنتجات';

  @override
  String get businessAdSupplyKuwait => 'التوريد للكويت';

  @override
  String get businessAdFactoryDescriptionHint =>
      'مثال: مصنع مياه معبأة بأبها، بننتج مياه شرب ومياه قلوية وجالونات بكل الأحجام.';

  @override
  String dealsBusinessTab(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'agency': 'إعلانات الوكالة',
      'distributor': 'إعلانات الموزّع',
      'products': 'إعلانات الموزّع',
      'factory': 'إعلانات المصنع',
      'other': 'إعلاناتي التجارية',
    });
    return '$_temp0';
  }

  @override
  String businessAdsFilter(String status, int count) {
    String _temp0 = intl.Intl.selectLogic(status, {
      'active': 'نشطة',
      'other': 'موقوفة',
    });
    return '$_temp0 ($count)';
  }

  @override
  String businessAdDistributionShort(String key) {
    String _temp0 = intl.Intl.selectLogic(key, {
      'exclusive': 'موزّع حصري',
      'non_exclusive': 'موزّع غير حصري',
      'wholesale': 'موزّع جملة',
      'retail': 'موزّع تجزئة',
      'other': 'موزّع',
    });
    return '$_temp0';
  }

  @override
  String get businessAdStatViews => 'مشاهدة';

  @override
  String get businessAdStatChats => 'محادثة';

  @override
  String get businessAdStatSaves => 'حفظ';

  @override
  String get businessAdDetails => 'تفاصيل الإعلان';

  @override
  String get businessAdLiveTitle => 'الإعلان نشط';

  @override
  String get businessAdPausedTitle => 'الإعلان موقف مؤقت';

  @override
  String businessAdVisibleBody(String kind, String posted) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'agency': 'ظاهر للتجار بقسم الوكالات',
      'distributor': 'ظاهر للمصانع والوكالات بقسم الموزعين',
      'products': 'ظاهر للمصانع والوكالات بقسم الموزعين',
      'factory': 'ظاهر للتجار بالكويت بقسم الصناعات السعودية',
      'other': 'ظاهر للتجار',
    });
    return '$_temp0 · $posted';
  }

  @override
  String businessAdPostedDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'منشور من $count يوم',
      few: 'منشور من $count أيام',
      two: 'منشور من يومين',
      one: 'منشور من يوم',
      zero: 'منشور اليوم',
    );
    return '$_temp0';
  }

  @override
  String get businessAdEdit => 'تعديل الإعلان';

  @override
  String get businessAdPause => 'توقيف';

  @override
  String get businessAdActivate => 'تفعيل';

  @override
  String get welcomeAgencies => 'الوكلاء والموزعين والمنتجات';

  @override
  String get welcomeSaudiIndustries => 'الصناعات السعودية';

  @override
  String homeAccountBadge(String type) {
    return 'حساب $type';
  }

  @override
  String get homeGuestBadge => 'تتصفّح كزائر';

  @override
  String get searchFilterTitle => 'البحث والفلتر';

  @override
  String get searchFilterSubtitle =>
      'اكتب وش تدوّر عليه وحدّد الفلاتر اللي تناسبك';

  @override
  String get allListingsSubtitle => 'كل الإعلانات بكل الأقسام بمكان واحد';

  @override
  String get registerPhoneSubtitle =>
      'رقم جوالك بس، وبنبعتلك رمز تحقق تفعّل فيه حسابك';

  @override
  String get registerSuccessPhoneBody =>
      'أهلاً فيك! تصفّح كل الفرص هلأ، ولما بدك توثّق حسابك بنطلب منك باقي بياناتك.';

  @override
  String get otpStepPhone => '1 · رقم الجوال';

  @override
  String get businessProfileSent =>
      'انحفظت بيانات حسابك التجاري وبعتناها للمراجعة';

  @override
  String get stepProfileTitle => 'بيانات الحساب';

  @override
  String get stepProfileBody => 'اسمك، صورتك، مدينتك ونبذة عنك';

  @override
  String get stepBusinessProfileBody => 'بيانات المسؤول والشركة والسجل التجاري';

  @override
  String get saveAndContinue => 'حفظ ومتابعة';

  @override
  String get profileDetailsSavedBody =>
      'خلصت خطوة بيانات الحساب، كمّل باقي خطوات التوثيق';

  @override
  String get profileDetailsNote =>
      'هاي البيانات بتظهر بصفحتك كمعلن وبتزيد ثقة الناس فيك';

  @override
  String get advertiserNameTitle => 'شو اسمك؟';

  @override
  String get advertiserNameSubtitle => 'قبل ما تنشر إعلانك بنحتاج اسمك بس';

  @override
  String get advertiserNameHelper => 'بيظهر على إعلاناتك كاسم المعلن';

  @override
  String addAdSubcategoryTitle(String name) {
    return 'داخل قسم «$name»';
  }

  @override
  String addAdSubcategoryAll(String name) {
    return 'كل $name';
  }

  @override
  String get accountNoName => 'مستخدم إتمام';

  @override
  String get errorFallbackTitle => 'صار خلل بسيط بعرض الصفحة';

  @override
  String get errorFallbackAction => 'رجوع للرئيسية';

  @override
  String get categoryCarsHint => 'سيارات ولوحات مميزة';

  @override
  String get categoryElectronicsHint => 'جوالات، لابتوبات، أجهزة';

  @override
  String get categoryAnimalsHint => 'خيل، إبل، طيور';

  @override
  String get motivationalTitle => 'إتمام 💜';

  @override
  String get motivationalChannelName => 'رسائل تحفيزية من إتمام';

  @override
  String get motivationalChannelDescription =>
      'رسالة تحفيزية من منصة إتمام كل 10 دقائق';

  @override
  String get motivationalMessage1 =>
      'فرصتك الجاية ممكن تكون بإعلان واحد! أضف إعلانك الحين 🚀';

  @override
  String get motivationalMessage2 =>
      'في مشاريع جديدة نزلت على إتمام، شوفها قبل غيرك 👀';

  @override
  String get motivationalMessage3 =>
      'السوم شغّال! زايد على المشروع اللي عاجبك وخلّيه إلك 🔨';

  @override
  String get motivationalMessage4 =>
      'كل صفقة كبيرة بلّشت بخطوة صغيرة. خطوتك اليوم على إتمام ✨';

  @override
  String get motivationalMessage5 =>
      'وثّق حسابك وخلّي البائعين والمشترين يثقوا فيك أكتر ✅';

  @override
  String get motivationalMessage6 =>
      'عندك مشروع بدك تبيعه؟ آلاف المستثمرين بيدوّروا عليه 💼';

  @override
  String get motivationalMessage7 =>
      'سيارات ولوحات مميزة وإلكترونيات جديدة بانتظارك على إتمام 🚗';

  @override
  String get motivationalMessage8 =>
      'لا تفوّت الفرصة! في سومات قربت تخلص اليوم ⏳';
}
