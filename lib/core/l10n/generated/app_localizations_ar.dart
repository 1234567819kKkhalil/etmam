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
  String get splashTagline => 'منصّة الفرص التجارية في الخليج';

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
  String get welcomeBack => 'أهلاً فيك من جديد';

  @override
  String get loginSubtitle => 'سجّل دخولك برقم الجوال وكلمة المرور';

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
      'باقي البيانات (الإيميل، الواتساب، الهوية) بنطلبها لما تضيف إعلان أو تسوم أول مرة.';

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
    return 'أهلاً $name';
  }

  @override
  String get homeGreetingGuest => 'أهلاً فيك';

  @override
  String get homeSubtitle => 'شو بتدوّر عليه اليوم؟';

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
}
