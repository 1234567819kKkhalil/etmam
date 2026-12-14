import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  /// No description provided for @appName.
  ///
  /// In ar, this message translates to:
  /// **'إتمام'**
  String get appName;

  /// No description provided for @splashTagline.
  ///
  /// In ar, this message translates to:
  /// **'منصّة الفرص التجارية في السعودية والكويت'**
  String get splashTagline;

  /// No description provided for @welcomeTitle.
  ///
  /// In ar, this message translates to:
  /// **'كل الفرص التجارية\nبمكان واحد'**
  String get welcomeTitle;

  /// No description provided for @welcomeSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'بيع واشترِ وأجّر المشاريع، سوم على الفرص، واطلب تمويل لصفقتك مباشرة.'**
  String get welcomeSubtitle;

  /// No description provided for @categorySaleProjects.
  ///
  /// In ar, this message translates to:
  /// **'مشاريع البيع والتقبيل'**
  String get categorySaleProjects;

  /// No description provided for @categoryRent.
  ///
  /// In ar, this message translates to:
  /// **'إيجار وتنازل'**
  String get categoryRent;

  /// No description provided for @categoryAuction.
  ///
  /// In ar, this message translates to:
  /// **'السوم المباشر'**
  String get categoryAuction;

  /// No description provided for @categoryFinancing.
  ///
  /// In ar, this message translates to:
  /// **'التمويل والحلول المالية'**
  String get categoryFinancing;

  /// No description provided for @createAccount.
  ///
  /// In ar, this message translates to:
  /// **'إنشاء حساب'**
  String get createAccount;

  /// No description provided for @login.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل الدخول'**
  String get login;

  /// No description provided for @browseAsGuest.
  ///
  /// In ar, this message translates to:
  /// **'تصفّح كزائر'**
  String get browseAsGuest;

  /// No description provided for @welcomeBack.
  ///
  /// In ar, this message translates to:
  /// **'أهلاً بعودتك'**
  String get welcomeBack;

  /// No description provided for @loginSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'سجّل دخولك برقم جوالك، وبنبعتلك رمز تحقق'**
  String get loginSubtitle;

  /// No description provided for @phone.
  ///
  /// In ar, this message translates to:
  /// **'رقم الجوال'**
  String get phone;

  /// No description provided for @password.
  ///
  /// In ar, this message translates to:
  /// **'كلمة المرور'**
  String get password;

  /// No description provided for @forgotPassword.
  ///
  /// In ar, this message translates to:
  /// **'نسيت كلمة المرور؟'**
  String get forgotPassword;

  /// No description provided for @genericError.
  ///
  /// In ar, this message translates to:
  /// **'صار خطأ، حاول مرة ثانية'**
  String get genericError;

  /// No description provided for @home.
  ///
  /// In ar, this message translates to:
  /// **'الرئيسية'**
  String get home;

  /// No description provided for @profile.
  ///
  /// In ar, this message translates to:
  /// **'حسابي'**
  String get profile;

  /// No description provided for @comingSoon.
  ///
  /// In ar, this message translates to:
  /// **'قيد البناء'**
  String get comingSoon;

  /// No description provided for @continueAction.
  ///
  /// In ar, this message translates to:
  /// **'متابعة'**
  String get continueAction;

  /// No description provided for @stepOf.
  ///
  /// In ar, this message translates to:
  /// **'{current} / {total}'**
  String stepOf(int current, int total);

  /// No description provided for @accountTypeTitle.
  ///
  /// In ar, this message translates to:
  /// **'اختر نوع حسابك'**
  String get accountTypeTitle;

  /// No description provided for @accountTypeSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'اختر النوع المناسب لنشاطك، وبتقدر تغيّره لاحقاً.'**
  String get accountTypeSubtitle;

  /// No description provided for @accountTypeRecommended.
  ///
  /// In ar, this message translates to:
  /// **'موصى به'**
  String get accountTypeRecommended;

  /// No description provided for @accountTypeChangeLater.
  ///
  /// In ar, this message translates to:
  /// **'بتقدر تغيّر نوع حسابك بأي وقت من الإعدادات'**
  String get accountTypeChangeLater;

  /// No description provided for @accountTypeSellerBuyer.
  ///
  /// In ar, this message translates to:
  /// **'بائع / مشتري'**
  String get accountTypeSellerBuyer;

  /// No description provided for @accountTypeSellerBuyerDesc.
  ///
  /// In ar, this message translates to:
  /// **'اعرض مشروعك للبيع، سوم، واشترِ فرص جاهزة'**
  String get accountTypeSellerBuyerDesc;

  /// No description provided for @accountTypeFinancier.
  ///
  /// In ar, this message translates to:
  /// **'تمويل مالي'**
  String get accountTypeFinancier;

  /// No description provided for @accountTypeFinancierDesc.
  ///
  /// In ar, this message translates to:
  /// **'اطلب عملاء لبنك أو لشركتك'**
  String get accountTypeFinancierDesc;

  /// No description provided for @accountTypeVisitor.
  ///
  /// In ar, this message translates to:
  /// **'زائر'**
  String get accountTypeVisitor;

  /// No description provided for @accountTypeVisitorDesc.
  ///
  /// In ar, this message translates to:
  /// **'تصفّح المشاريع والسوم بدون ما تسجّل'**
  String get accountTypeVisitorDesc;

  /// No description provided for @accountTypeBusiness.
  ///
  /// In ar, this message translates to:
  /// **'الوكلاء والموزعين والمنتجات'**
  String get accountTypeBusiness;

  /// No description provided for @accountTypeBusinessDesc.
  ///
  /// In ar, this message translates to:
  /// **'اعرض وكالتك أو خدمات التوزيع أو منتجاتك بالجملة'**
  String get accountTypeBusinessDesc;

  /// No description provided for @accountTypeSaudiFactory.
  ///
  /// In ar, this message translates to:
  /// **'المصانع السعودية'**
  String get accountTypeSaudiFactory;

  /// No description provided for @accountTypeSaudiFactoryDesc.
  ///
  /// In ar, this message translates to:
  /// **'اعرض مصنعك ومنتجاتك للتجار بالكويت'**
  String get accountTypeSaudiFactoryDesc;

  /// No description provided for @registerTitle.
  ///
  /// In ar, this message translates to:
  /// **'إنشاء حساب'**
  String get registerTitle;

  /// No description provided for @registerSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'4 بيانات بس وبتصير جاهز'**
  String get registerSubtitle;

  /// No description provided for @addPhoto.
  ///
  /// In ar, this message translates to:
  /// **'أضف صورتك الشخصية'**
  String get addPhoto;

  /// No description provided for @changePhoto.
  ///
  /// In ar, this message translates to:
  /// **'تغيير الصورة'**
  String get changePhoto;

  /// No description provided for @photoHint.
  ///
  /// In ar, this message translates to:
  /// **'اختياري · بتزيد ثقة المشترين فيك'**
  String get photoHint;

  /// No description provided for @fullName.
  ///
  /// In ar, this message translates to:
  /// **'الاسم الكامل'**
  String get fullName;

  /// No description provided for @fullNameHint.
  ///
  /// In ar, this message translates to:
  /// **'اكتب اسمك الكامل'**
  String get fullNameHint;

  /// No description provided for @country.
  ///
  /// In ar, this message translates to:
  /// **'الدولة'**
  String get country;

  /// No description provided for @selectCountry.
  ///
  /// In ar, this message translates to:
  /// **'اختر الدولة'**
  String get selectCountry;

  /// No description provided for @city.
  ///
  /// In ar, this message translates to:
  /// **'المدينة'**
  String get city;

  /// No description provided for @choose.
  ///
  /// In ar, this message translates to:
  /// **'اختر'**
  String get choose;

  /// No description provided for @cityRequired.
  ///
  /// In ar, this message translates to:
  /// **'اختر المدينة'**
  String get cityRequired;

  /// No description provided for @passwordHint.
  ///
  /// In ar, this message translates to:
  /// **'8 أحرف على الأقل'**
  String get passwordHint;

  /// No description provided for @bio.
  ///
  /// In ar, this message translates to:
  /// **'نبذة عنك (اختياري)'**
  String get bio;

  /// No description provided for @bioHint.
  ///
  /// In ar, this message translates to:
  /// **'عرّف عن حالك بسطرين: شو مجالك؟ وشو بتدور عليه؟'**
  String get bioHint;

  /// No description provided for @termsPrefix.
  ///
  /// In ar, this message translates to:
  /// **'أوافق على '**
  String get termsPrefix;

  /// No description provided for @termsAndConditions.
  ///
  /// In ar, this message translates to:
  /// **'الشروط والأحكام'**
  String get termsAndConditions;

  /// No description provided for @termsAnd.
  ///
  /// In ar, this message translates to:
  /// **' و'**
  String get termsAnd;

  /// No description provided for @privacyPolicy.
  ///
  /// In ar, this message translates to:
  /// **'سياسة الخصوصية'**
  String get privacyPolicy;

  /// No description provided for @termsRequired.
  ///
  /// In ar, this message translates to:
  /// **'لازم توافق على الشروط والأحكام عشان تكمل'**
  String get termsRequired;

  /// No description provided for @registerLaterNote.
  ///
  /// In ar, this message translates to:
  /// **'باقي بياناتك بتكمّلها من «توثيق الحساب»، ولما تضيف أول إعلان بنسألك عن اسمك بس.'**
  String get registerLaterNote;

  /// No description provided for @haveAccount.
  ///
  /// In ar, this message translates to:
  /// **'عندك حساب؟  '**
  String get haveAccount;

  /// No description provided for @loginLink.
  ///
  /// In ar, this message translates to:
  /// **'سجّل دخول'**
  String get loginLink;

  /// No description provided for @createAccountAction.
  ///
  /// In ar, this message translates to:
  /// **'إنشاء الحساب'**
  String get createAccountAction;

  /// No description provided for @registerSuccessTitle.
  ///
  /// In ar, this message translates to:
  /// **'تم إنشاء حسابك\nفي منصة إتمام'**
  String get registerSuccessTitle;

  /// No description provided for @registerSuccessBody.
  ///
  /// In ar, this message translates to:
  /// **'أهلاً فيك يا {name}! تصفّح كل الفرص هلأ، ولما تضيف إعلان أو تسوم بنطلب منك تكمّل باقي بياناتك.'**
  String registerSuccessBody(String name);

  /// No description provided for @startNow.
  ///
  /// In ar, this message translates to:
  /// **'ابدأ الآن'**
  String get startNow;

  /// No description provided for @change.
  ///
  /// In ar, this message translates to:
  /// **'تغيير'**
  String get change;

  /// No description provided for @confirm.
  ///
  /// In ar, this message translates to:
  /// **'تأكيد'**
  String get confirm;

  /// No description provided for @showMore.
  ///
  /// In ar, this message translates to:
  /// **'+ المزيد'**
  String get showMore;

  /// No description provided for @showLess.
  ///
  /// In ar, this message translates to:
  /// **'إخفاء'**
  String get showLess;

  /// No description provided for @businessKindTitle.
  ///
  /// In ar, this message translates to:
  /// **'شو نوع نشاطك؟'**
  String get businessKindTitle;

  /// No description provided for @businessKindSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'اختر النوع عشان نجهّزلك الخطوات المناسبة'**
  String get businessKindSubtitle;

  /// No description provided for @kindAgency.
  ///
  /// In ar, this message translates to:
  /// **'وكالة'**
  String get kindAgency;

  /// No description provided for @kindAgencyDesc.
  ///
  /// In ar, this message translates to:
  /// **'عندك وكالة حصرية أو علامة تجارية'**
  String get kindAgencyDesc;

  /// No description provided for @kindDistributor.
  ///
  /// In ar, this message translates to:
  /// **'موزّع'**
  String get kindDistributor;

  /// No description provided for @kindDistributorDesc.
  ///
  /// In ar, this message translates to:
  /// **'شركة توزيع بتغطي مناطق وقنوات بيع'**
  String get kindDistributorDesc;

  /// No description provided for @kindProducts.
  ///
  /// In ar, this message translates to:
  /// **'منتجات بالجملة'**
  String get kindProducts;

  /// No description provided for @kindProductsDesc.
  ///
  /// In ar, this message translates to:
  /// **'مصنع أو مورد بيبيع كميات وجملة'**
  String get kindProductsDesc;

  /// No description provided for @businessTitleAgency.
  ///
  /// In ar, this message translates to:
  /// **'إنشاء حساب وكالة'**
  String get businessTitleAgency;

  /// No description provided for @businessTitleDistributor.
  ///
  /// In ar, this message translates to:
  /// **'إنشاء حساب موزّع'**
  String get businessTitleDistributor;

  /// No description provided for @businessTitleProducts.
  ///
  /// In ar, this message translates to:
  /// **'إنشاء حساب منتجات'**
  String get businessTitleProducts;

  /// No description provided for @businessTitleFactory.
  ///
  /// In ar, this message translates to:
  /// **'إنشاء حساب مصنع'**
  String get businessTitleFactory;

  /// No description provided for @stepProgress.
  ///
  /// In ar, this message translates to:
  /// **'الخطوة {current} من {total} · {title}'**
  String stepProgress(int current, int total, String title);

  /// No description provided for @nextTo.
  ///
  /// In ar, this message translates to:
  /// **'التالي · {title}'**
  String nextTo(String title);

  /// No description provided for @stepAgencyPerson.
  ///
  /// In ar, this message translates to:
  /// **'بيانات ممثل الوكالة'**
  String get stepAgencyPerson;

  /// No description provided for @stepResponsiblePerson.
  ///
  /// In ar, this message translates to:
  /// **'بيانات الشخص المسؤول'**
  String get stepResponsiblePerson;

  /// No description provided for @stepAgencyCompany.
  ///
  /// In ar, this message translates to:
  /// **'بيانات الوكالة'**
  String get stepAgencyCompany;

  /// No description provided for @stepDistributorCompany.
  ///
  /// In ar, this message translates to:
  /// **'بيانات شركة التوزيع'**
  String get stepDistributorCompany;

  /// No description provided for @stepProductsCompany.
  ///
  /// In ar, this message translates to:
  /// **'بيانات المصنع / المورد'**
  String get stepProductsCompany;

  /// No description provided for @stepFactoryCompany.
  ///
  /// In ar, this message translates to:
  /// **'بيانات المصنع'**
  String get stepFactoryCompany;

  /// No description provided for @stepOperations.
  ///
  /// In ar, this message translates to:
  /// **'القدرة التشغيلية'**
  String get stepOperations;

  /// No description provided for @stepVerification.
  ///
  /// In ar, this message translates to:
  /// **'بيانات التوثيق'**
  String get stepVerification;

  /// No description provided for @stepVerificationOptional.
  ///
  /// In ar, this message translates to:
  /// **'بيانات التوثيق (اختياري)'**
  String get stepVerificationOptional;

  /// No description provided for @sectionAccountData.
  ///
  /// In ar, this message translates to:
  /// **'بيانات إنشاء الحساب'**
  String get sectionAccountData;

  /// No description provided for @sectionAgencyPersonSub.
  ///
  /// In ar, this message translates to:
  /// **'بيانات ممثل الوكالة اللي بيدير الحساب'**
  String get sectionAgencyPersonSub;

  /// No description provided for @sectionDistributorPersonSub.
  ///
  /// In ar, this message translates to:
  /// **'الشخص اللي بيدير حساب التوزيع'**
  String get sectionDistributorPersonSub;

  /// No description provided for @sectionProductsPersonSub.
  ///
  /// In ar, this message translates to:
  /// **'الشخص اللي بيدير حساب المنتجات'**
  String get sectionProductsPersonSub;

  /// No description provided for @sectionFactoryPersonSub.
  ///
  /// In ar, this message translates to:
  /// **'الشخص اللي بيدير حساب المصنع'**
  String get sectionFactoryPersonSub;

  /// No description provided for @agencyPhoto.
  ///
  /// In ar, this message translates to:
  /// **'صورتك الشخصية'**
  String get agencyPhoto;

  /// No description provided for @agencyPhotoHint.
  ///
  /// In ar, this message translates to:
  /// **'صورة ممثل الوكالة نفسه'**
  String get agencyPhotoHint;

  /// No description provided for @agencyRepName.
  ///
  /// In ar, this message translates to:
  /// **'الاسم الكامل لممثل الوكالة'**
  String get agencyRepName;

  /// No description provided for @personNameHelper.
  ///
  /// In ar, this message translates to:
  /// **'اسم الشخص اللي بيدير الحساب'**
  String get personNameHelper;

  /// No description provided for @jobTitle.
  ///
  /// In ar, this message translates to:
  /// **'الصفة / المسمى الوظيفي'**
  String get jobTitle;

  /// No description provided for @jobTitleRequired.
  ///
  /// In ar, this message translates to:
  /// **'اختر الصفة'**
  String get jobTitleRequired;

  /// No description provided for @phoneWhatsapp.
  ///
  /// In ar, this message translates to:
  /// **'رقم الجوال (واتساب)'**
  String get phoneWhatsapp;

  /// No description provided for @phoneOtpHelper.
  ///
  /// In ar, this message translates to:
  /// **'أساسي للتفعيل برمز التحقق (OTP) وللتواصل معك'**
  String get phoneOtpHelper;

  /// No description provided for @sectionDistributorCompany.
  ///
  /// In ar, this message translates to:
  /// **'بيانات شركة / مؤسسة التوزيع'**
  String get sectionDistributorCompany;

  /// No description provided for @sectionAgencyCompanySub.
  ///
  /// In ar, this message translates to:
  /// **'بيانات الشركة اللي بتظهر ع بطاقاتك'**
  String get sectionAgencyCompanySub;

  /// No description provided for @sectionDistributorCompanySub.
  ///
  /// In ar, this message translates to:
  /// **'بيانات الشركة اللي بتظهر للمصانع والوكالات'**
  String get sectionDistributorCompanySub;

  /// No description provided for @sectionProductsCompanySub.
  ///
  /// In ar, this message translates to:
  /// **'مخصصة لبيع الكميات والجملة'**
  String get sectionProductsCompanySub;

  /// No description provided for @sectionFactoryCompanySub.
  ///
  /// In ar, this message translates to:
  /// **'بتظهر للتجار بالكويت'**
  String get sectionFactoryCompanySub;

  /// No description provided for @companyLogo.
  ///
  /// In ar, this message translates to:
  /// **'شعار الشركة (Logo)'**
  String get companyLogo;

  /// No description provided for @uploadCompanyLogo.
  ///
  /// In ar, this message translates to:
  /// **'ارفع شعار الشركة'**
  String get uploadCompanyLogo;

  /// No description provided for @companyLogoHintAgency.
  ///
  /// In ar, this message translates to:
  /// **'بيرفع مصداقية حسابك ع البطاقات · PNG أو JPG'**
  String get companyLogoHintAgency;

  /// No description provided for @companyLogoHintDistributor.
  ///
  /// In ar, this message translates to:
  /// **'بيظهر ع بطاقتك للمصانع · PNG أو JPG'**
  String get companyLogoHintDistributor;

  /// No description provided for @factoryLogoOptional.
  ///
  /// In ar, this message translates to:
  /// **'شعار المصنع أو الشركة (Logo) · اختياري'**
  String get factoryLogoOptional;

  /// No description provided for @uploadLogo.
  ///
  /// In ar, this message translates to:
  /// **'ارفع الشعار'**
  String get uploadLogo;

  /// No description provided for @logoOptionalHint.
  ///
  /// In ar, this message translates to:
  /// **'اختياري وقت التسجيل · PNG أو JPG'**
  String get logoOptionalHint;

  /// No description provided for @logoUploaded.
  ///
  /// In ar, this message translates to:
  /// **'تم رفع الشعار'**
  String get logoUploaded;

  /// No description provided for @tapToChange.
  ///
  /// In ar, this message translates to:
  /// **'اضغط للتغيير'**
  String get tapToChange;

  /// No description provided for @logoRequired.
  ///
  /// In ar, this message translates to:
  /// **'ارفع شعار الشركة'**
  String get logoRequired;

  /// No description provided for @agencyCompanyName.
  ///
  /// In ar, this message translates to:
  /// **'اسم الشركة / المؤسسة الرسمي'**
  String get agencyCompanyName;

  /// No description provided for @distributorCompanyName.
  ///
  /// In ar, this message translates to:
  /// **'اسم شركة / مؤسسة التوزيع'**
  String get distributorCompanyName;

  /// No description provided for @factoryCompanyName.
  ///
  /// In ar, this message translates to:
  /// **'اسم المصنع / الشركة / المؤسسة'**
  String get factoryCompanyName;

  /// No description provided for @companyNameHint.
  ///
  /// In ar, this message translates to:
  /// **'اكتب الاسم الرسمي'**
  String get companyNameHint;

  /// No description provided for @companyNameRequired.
  ///
  /// In ar, this message translates to:
  /// **'اكتب اسم الشركة'**
  String get companyNameRequired;

  /// No description provided for @brandName.
  ///
  /// In ar, this message translates to:
  /// **'اسم العلامة التجارية (Brand Name) · اختياري'**
  String get brandName;

  /// No description provided for @brandNameHint.
  ///
  /// In ar, this message translates to:
  /// **'إذا اسم الماركة غير اسم السجل التجاري'**
  String get brandNameHint;

  /// No description provided for @countryAndCity.
  ///
  /// In ar, this message translates to:
  /// **'الدولة والمدينة'**
  String get countryAndCity;

  /// No description provided for @headquarters.
  ///
  /// In ar, this message translates to:
  /// **'المقر الرئيسي (الدولة والمدينة)'**
  String get headquarters;

  /// No description provided for @establishedYear.
  ///
  /// In ar, this message translates to:
  /// **'سنة التأسيس / بداية النشاط'**
  String get establishedYear;

  /// No description provided for @establishedYearHint.
  ///
  /// In ar, this message translates to:
  /// **'مثلاً 2015'**
  String get establishedYearHint;

  /// No description provided for @establishedYearHelper.
  ///
  /// In ar, this message translates to:
  /// **'بتعطي ثقة فورية للمصانع والوكالات'**
  String get establishedYearHelper;

  /// No description provided for @establishedYearInvalid.
  ///
  /// In ar, this message translates to:
  /// **'اكتب سنة صحيحة'**
  String get establishedYearInvalid;

  /// No description provided for @coverageAreas.
  ///
  /// In ar, this message translates to:
  /// **'مناطق التغطية الفعلية'**
  String get coverageAreas;

  /// No description provided for @coverageHelper.
  ///
  /// In ar, this message translates to:
  /// **'بتقدر تختار أكثر من مدينة أو منطقة'**
  String get coverageHelper;

  /// No description provided for @coverageRequired.
  ///
  /// In ar, this message translates to:
  /// **'اختر منطقة وحدة على الأقل'**
  String get coverageRequired;

  /// No description provided for @sector.
  ///
  /// In ar, this message translates to:
  /// **'القطاع'**
  String get sector;

  /// No description provided for @sectorProducts.
  ///
  /// In ar, this message translates to:
  /// **'القطاع / مجال المنتجات'**
  String get sectorProducts;

  /// No description provided for @distributorSectors.
  ///
  /// In ar, this message translates to:
  /// **'القطاعات / المجالات اللي بتوزّع فيها'**
  String get distributorSectors;

  /// No description provided for @industryType.
  ///
  /// In ar, this message translates to:
  /// **'نوع الصناعة'**
  String get industryType;

  /// No description provided for @selectedSector.
  ///
  /// In ar, this message translates to:
  /// **'القطاع المختار'**
  String get selectedSector;

  /// No description provided for @selectedIndustry.
  ///
  /// In ar, this message translates to:
  /// **'الصناعة المختارة'**
  String get selectedIndustry;

  /// No description provided for @sectorsSelectedCount.
  ///
  /// In ar, this message translates to:
  /// **'{count} قطاعات مختارة'**
  String sectorsSelectedCount(int count);

  /// No description provided for @chooseSector.
  ///
  /// In ar, this message translates to:
  /// **'اختر القطاع'**
  String get chooseSector;

  /// No description provided for @chooseSectors.
  ///
  /// In ar, this message translates to:
  /// **'اختر القطاعات'**
  String get chooseSectors;

  /// No description provided for @chooseIndustry.
  ///
  /// In ar, this message translates to:
  /// **'اختر نوع الصناعة'**
  String get chooseIndustry;

  /// No description provided for @sectorRequired.
  ///
  /// In ar, this message translates to:
  /// **'اختر القطاع'**
  String get sectorRequired;

  /// No description provided for @industryRequired.
  ///
  /// In ar, this message translates to:
  /// **'اختر نوع الصناعة'**
  String get industryRequired;

  /// No description provided for @agencySectorHelper.
  ///
  /// In ar, this message translates to:
  /// **'بتختار قطاع واحد بس، وبيظهر ع بطاقات وكالتك'**
  String get agencySectorHelper;

  /// No description provided for @singleSectorHelper.
  ///
  /// In ar, this message translates to:
  /// **'بتختار قطاع واحد بس'**
  String get singleSectorHelper;

  /// No description provided for @multiSectorHelper.
  ///
  /// In ar, this message translates to:
  /// **'بتقدر تختار أكثر من قطاع'**
  String get multiSectorHelper;

  /// No description provided for @singleIndustryHelper.
  ///
  /// In ar, this message translates to:
  /// **'بتختار نوع صناعة واحد بس'**
  String get singleIndustryHelper;

  /// No description provided for @sheetAgencySector.
  ///
  /// In ar, this message translates to:
  /// **'اختر قطاع وكالتك'**
  String get sheetAgencySector;

  /// No description provided for @sheetDistributorSectors.
  ///
  /// In ar, this message translates to:
  /// **'اختر القطاعات اللي بتوزّع فيها'**
  String get sheetDistributorSectors;

  /// No description provided for @sheetProductsSector.
  ///
  /// In ar, this message translates to:
  /// **'اختر قطاع منتجاتك'**
  String get sheetProductsSector;

  /// No description provided for @sheetIndustry.
  ///
  /// In ar, this message translates to:
  /// **'اختر نوع الصناعة'**
  String get sheetIndustry;

  /// No description provided for @sheetSingleSectorSub.
  ///
  /// In ar, this message translates to:
  /// **'قطاع واحد بس، وبتقدر تغيّره بعدين من الإعدادات'**
  String get sheetSingleSectorSub;

  /// No description provided for @sheetMultiSectorSub.
  ///
  /// In ar, this message translates to:
  /// **'بتقدر تختار أكثر من قطاع'**
  String get sheetMultiSectorSub;

  /// No description provided for @sheetIndustrySub.
  ///
  /// In ar, this message translates to:
  /// **'نوع صناعة واحد بس، وبتقدر تغيّره بعدين من الإعدادات'**
  String get sheetIndustrySub;

  /// No description provided for @confirmSector.
  ///
  /// In ar, this message translates to:
  /// **'تأكيد القطاع'**
  String get confirmSector;

  /// No description provided for @confirmSectors.
  ///
  /// In ar, this message translates to:
  /// **'تأكيد القطاعات'**
  String get confirmSectors;

  /// No description provided for @confirmIndustry.
  ///
  /// In ar, this message translates to:
  /// **'تأكيد الصناعة'**
  String get confirmIndustry;

  /// No description provided for @supplierType.
  ///
  /// In ar, this message translates to:
  /// **'نوع المورد'**
  String get supplierType;

  /// No description provided for @facilityType.
  ///
  /// In ar, this message translates to:
  /// **'نوع المنشأة'**
  String get facilityType;

  /// No description provided for @supplierTypeRequired.
  ///
  /// In ar, this message translates to:
  /// **'اختر النوع'**
  String get supplierTypeRequired;

  /// No description provided for @shippingScope.
  ///
  /// In ar, this message translates to:
  /// **'نطاق التوريد / الشحن'**
  String get shippingScope;

  /// No description provided for @shippingHelper.
  ///
  /// In ar, this message translates to:
  /// **'بتقدر تختار أكثر من نطاق'**
  String get shippingHelper;

  /// No description provided for @shippingRequired.
  ///
  /// In ar, this message translates to:
  /// **'اختر نطاق واحد على الأقل'**
  String get shippingRequired;

  /// No description provided for @sectionOperationsSub.
  ///
  /// In ar, this message translates to:
  /// **'بتبيّن للمصانع قديش بتقدر توزّع'**
  String get sectionOperationsSub;

  /// No description provided for @fleetSize.
  ///
  /// In ar, this message translates to:
  /// **'حجم الأسطول (عدد السيارات)'**
  String get fleetSize;

  /// No description provided for @fleetSizeHint.
  ///
  /// In ar, this message translates to:
  /// **'مثلاً 18 سيارة'**
  String get fleetSizeHint;

  /// No description provided for @pointsOfSale.
  ///
  /// In ar, this message translates to:
  /// **'عدد نقاط البيع المغطاة'**
  String get pointsOfSale;

  /// No description provided for @pointsOfSaleHint.
  ///
  /// In ar, this message translates to:
  /// **'مثلاً 220 نقطة بيع'**
  String get pointsOfSaleHint;

  /// No description provided for @numberRequired.
  ///
  /// In ar, this message translates to:
  /// **'اكتب رقم'**
  String get numberRequired;

  /// No description provided for @channels.
  ///
  /// In ar, this message translates to:
  /// **'قنوات التوزيع اللي بتغطيها'**
  String get channels;

  /// No description provided for @channelsHelper.
  ///
  /// In ar, this message translates to:
  /// **'بتقدر تختار أكثر من قناة'**
  String get channelsHelper;

  /// No description provided for @channelsRequired.
  ///
  /// In ar, this message translates to:
  /// **'اختر قناة وحدة على الأقل'**
  String get channelsRequired;

  /// No description provided for @sectionVerificationAgencySub.
  ///
  /// In ar, this message translates to:
  /// **'بنوثّق حسابك عشان يظهر عليه علامة التوثيق'**
  String get sectionVerificationAgencySub;

  /// No description provided for @sectionVerificationOptionalSub.
  ///
  /// In ar, this message translates to:
  /// **'اختيارية وقت التسجيل · للحصول على شارة «موثّق»'**
  String get sectionVerificationOptionalSub;

  /// No description provided for @crNumber.
  ///
  /// In ar, this message translates to:
  /// **'رقم السجل التجاري'**
  String get crNumber;

  /// No description provided for @crNumberHint.
  ///
  /// In ar, this message translates to:
  /// **'مثلاً 1010 456 789'**
  String get crNumberHint;

  /// No description provided for @crNumberRequired.
  ///
  /// In ar, this message translates to:
  /// **'اكتب رقم السجل التجاري'**
  String get crNumberRequired;

  /// No description provided for @crFileAgency.
  ///
  /// In ar, this message translates to:
  /// **'صورة السجل التجاري أو شهادة تسجيل العلامة التجارية'**
  String get crFileAgency;

  /// No description provided for @crFileDistributor.
  ///
  /// In ar, this message translates to:
  /// **'صورة السجل التجاري (PDF / صورة)'**
  String get crFileDistributor;

  /// No description provided for @crFileIndustrial.
  ///
  /// In ar, this message translates to:
  /// **'صورة السجل التجاري أو الرخصة الصناعية (PDF / صورة)'**
  String get crFileIndustrial;

  /// No description provided for @uploadCrFile.
  ///
  /// In ar, this message translates to:
  /// **'ارفع صورة السجل'**
  String get uploadCrFile;

  /// No description provided for @crFileHint.
  ///
  /// In ar, this message translates to:
  /// **'PDF أو صورة · حجم أقصى 10 MB'**
  String get crFileHint;

  /// No description provided for @crFileRequired.
  ///
  /// In ar, this message translates to:
  /// **'ارفع صورة السجل التجاري'**
  String get crFileRequired;

  /// No description provided for @fileTooLarge.
  ///
  /// In ar, this message translates to:
  /// **'الملف أكبر من 10 MB، اختر ملف أصغر'**
  String get fileTooLarge;

  /// No description provided for @fileUploadedMeta.
  ///
  /// In ar, this message translates to:
  /// **'{type} · {size} · تم الرفع'**
  String fileUploadedMeta(String type, String size);

  /// No description provided for @reviewNoteAgency.
  ///
  /// In ar, this message translates to:
  /// **'بنراجع بيانات التوثيق خلال 24 ساعة، وبعدها بيظهر على حساب الوكالة علامة التوثيق.'**
  String get reviewNoteAgency;

  /// No description provided for @reviewNoteDistributor.
  ///
  /// In ar, this message translates to:
  /// **'بتقدر تتخطّى التوثيق هلأ وتكمّله بعدين من الإعدادات، بس شارة «موثّق» بتزيد ثقة المصانع فيك.'**
  String get reviewNoteDistributor;

  /// No description provided for @reviewNoteProducts.
  ///
  /// In ar, this message translates to:
  /// **'بتقدر تتخطّى التوثيق هلأ وتكمّله بعدين من الإعدادات، بس شارة «موثّق» بتزيد ثقة التجار بمنتجاتك.'**
  String get reviewNoteProducts;

  /// No description provided for @reviewNoteFactory.
  ///
  /// In ar, this message translates to:
  /// **'بتقدر تتخطّى التوثيق هلأ وتكمّله بعدين من الإعدادات، بس شارة «موثّق» بتزيد ثقة التجار الكويتيين بمصنعك.'**
  String get reviewNoteFactory;

  /// No description provided for @submitAgency.
  ///
  /// In ar, this message translates to:
  /// **'إنشاء حساب الوكالة'**
  String get submitAgency;

  /// No description provided for @submitDistributor.
  ///
  /// In ar, this message translates to:
  /// **'إنشاء حساب الموزّع'**
  String get submitDistributor;

  /// No description provided for @submitGeneric.
  ///
  /// In ar, this message translates to:
  /// **'إنشاء الحساب'**
  String get submitGeneric;

  /// No description provided for @skipVerification.
  ///
  /// In ar, this message translates to:
  /// **'تخطّي التوثيق وإنشاء الحساب'**
  String get skipVerification;

  /// No description provided for @otpTitle.
  ///
  /// In ar, this message translates to:
  /// **'رمز التحقق'**
  String get otpTitle;

  /// No description provided for @otpSentPhone.
  ///
  /// In ar, this message translates to:
  /// **'أرسلنا رمز تفعيل {account} لجوالك المنتهي بـ {digits}'**
  String otpSentPhone(String account, String digits);

  /// No description provided for @otpSentWhatsapp.
  ///
  /// In ar, this message translates to:
  /// **'أرسلنا رمز تفعيل {account} لواتسابك المنتهي بـ {digits}'**
  String otpSentWhatsapp(String account, String digits);

  /// No description provided for @otpAccountAgency.
  ///
  /// In ar, this message translates to:
  /// **'حساب الوكالة'**
  String get otpAccountAgency;

  /// No description provided for @otpAccountDistributor.
  ///
  /// In ar, this message translates to:
  /// **'حساب الموزّع'**
  String get otpAccountDistributor;

  /// No description provided for @otpAccountProducts.
  ///
  /// In ar, this message translates to:
  /// **'حساب المنتجات'**
  String get otpAccountProducts;

  /// No description provided for @otpAccountFactory.
  ///
  /// In ar, this message translates to:
  /// **'حساب المصنع'**
  String get otpAccountFactory;

  /// No description provided for @otpStepAccount.
  ///
  /// In ar, this message translates to:
  /// **'1 · بيانات الحساب'**
  String get otpStepAccount;

  /// No description provided for @otpStepCode.
  ///
  /// In ar, this message translates to:
  /// **'2 · رمز التحقق'**
  String get otpStepCode;

  /// No description provided for @otpStepDone.
  ///
  /// In ar, this message translates to:
  /// **'3 · تم الانضمام'**
  String get otpStepDone;

  /// No description provided for @otpEnterCode.
  ///
  /// In ar, this message translates to:
  /// **'دخّل الرمز'**
  String get otpEnterCode;

  /// No description provided for @otpResendIn.
  ///
  /// In ar, this message translates to:
  /// **'ما وصلك؟ بتقدر تعيد الإرسال بعد'**
  String get otpResendIn;

  /// No description provided for @otpResend.
  ///
  /// In ar, this message translates to:
  /// **'ما وصلك؟ أعد إرسال الرمز'**
  String get otpResend;

  /// No description provided for @otpResent.
  ///
  /// In ar, this message translates to:
  /// **'أرسلنا رمز جديد'**
  String get otpResent;

  /// No description provided for @otpChangeNumber.
  ///
  /// In ar, this message translates to:
  /// **'تغيير الرقم'**
  String get otpChangeNumber;

  /// No description provided for @joinTitle.
  ///
  /// In ar, this message translates to:
  /// **'شكراً لك على انضمامك\nفي منصة إتمام'**
  String get joinTitle;

  /// No description provided for @joinBodyAgency.
  ///
  /// In ar, this message translates to:
  /// **'أهلاً فيك يا {name}، حساب وكالة «{company}» صار جاهز. بنراجع بيانات التوثيق خلال 24 ساعة وبيظهر ع حسابك علامة التوثيق.'**
  String joinBodyAgency(String name, String company);

  /// No description provided for @joinBodyDistributor.
  ///
  /// In ar, this message translates to:
  /// **'أهلاً فيك يا {name}، حساب الموزّع «{company}» صار جاهز، وصار فيك تتواصل مع المصانع والوكالات.'**
  String joinBodyDistributor(String name, String company);

  /// No description provided for @joinBodyProducts.
  ///
  /// In ar, this message translates to:
  /// **'أهلاً فيك يا {name}، حساب «{company}» صار جاهز، وصار فيك تعرض منتجاتك للتجار بالجملة.'**
  String joinBodyProducts(String name, String company);

  /// No description provided for @joinBodyFactory.
  ///
  /// In ar, this message translates to:
  /// **'أهلاً فيك يا {name}، حساب «{company}» صار جاهز، وصار فيك توصل للتجار بالكويت.'**
  String joinBodyFactory(String name, String company);

  /// No description provided for @forgotSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'دخّل رقم جوالك وبنرسلك رمز تحقق'**
  String get forgotSubtitle;

  /// No description provided for @resetStepPhone.
  ///
  /// In ar, this message translates to:
  /// **'1 · رقم الجوال'**
  String get resetStepPhone;

  /// No description provided for @resetStepPassword.
  ///
  /// In ar, this message translates to:
  /// **'3 · كلمة جديدة'**
  String get resetStepPassword;

  /// No description provided for @resetSmsNote.
  ///
  /// In ar, this message translates to:
  /// **'الرمز بيوصلك برسالة نصية على نفس الرقم'**
  String get resetSmsNote;

  /// No description provided for @rememberedIt.
  ///
  /// In ar, this message translates to:
  /// **'تذكرتها؟  '**
  String get rememberedIt;

  /// No description provided for @sendCode.
  ///
  /// In ar, this message translates to:
  /// **'إرسال الرمز'**
  String get sendCode;

  /// No description provided for @resetCodeSent.
  ///
  /// In ar, this message translates to:
  /// **'أرسلنا رمز من {length} أرقام على رقمك المنتهي بـ {digits}'**
  String resetCodeSent(int length, String digits);

  /// No description provided for @newPasswordTitle.
  ///
  /// In ar, this message translates to:
  /// **'كلمة مرور جديدة'**
  String get newPasswordTitle;

  /// No description provided for @newPasswordSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'اختر كلمة مرور قوية ما استخدمتها قبل'**
  String get newPasswordSubtitle;

  /// No description provided for @newPasswordLabel.
  ///
  /// In ar, this message translates to:
  /// **'كلمة المرور الجديدة'**
  String get newPasswordLabel;

  /// No description provided for @confirmPasswordLabel.
  ///
  /// In ar, this message translates to:
  /// **'تأكيد كلمة المرور'**
  String get confirmPasswordLabel;

  /// No description provided for @passwordRuleLength.
  ///
  /// In ar, this message translates to:
  /// **'8 أحرف على الأقل'**
  String get passwordRuleLength;

  /// No description provided for @passwordRuleUpperDigit.
  ///
  /// In ar, this message translates to:
  /// **'حرف كبير ورقم'**
  String get passwordRuleUpperDigit;

  /// No description provided for @passwordRuleMatch.
  ///
  /// In ar, this message translates to:
  /// **'الكلمتين متطابقتين'**
  String get passwordRuleMatch;

  /// No description provided for @savePassword.
  ///
  /// In ar, this message translates to:
  /// **'حفظ كلمة المرور'**
  String get savePassword;

  /// No description provided for @passwordChangedTitle.
  ///
  /// In ar, this message translates to:
  /// **'تم تغيير كلمة المرور'**
  String get passwordChangedTitle;

  /// No description provided for @passwordChangedBody.
  ///
  /// In ar, this message translates to:
  /// **'سجّل دخولك هلأ بكلمة المرور الجديدة.'**
  String get passwordChangedBody;

  /// No description provided for @homeGreeting.
  ///
  /// In ar, this message translates to:
  /// **'هلا والله يا {name}'**
  String homeGreeting(String name);

  /// No description provided for @homeGreetingGuest.
  ///
  /// In ar, this message translates to:
  /// **'يا هلا ومرحبا'**
  String get homeGreetingGuest;

  /// No description provided for @homeSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'وش تدوّر عليه اليوم؟'**
  String get homeSubtitle;

  /// No description provided for @homeSearchHint.
  ///
  /// In ar, this message translates to:
  /// **'ابحث عن مشروع، سوم أو برقم الإعلان…'**
  String get homeSearchHint;

  /// No description provided for @notifications.
  ///
  /// In ar, this message translates to:
  /// **'الإشعارات'**
  String get notifications;

  /// No description provided for @search.
  ///
  /// In ar, this message translates to:
  /// **'البحث'**
  String get search;

  /// No description provided for @chooseCountry.
  ///
  /// In ar, this message translates to:
  /// **'اختر دولتك'**
  String get chooseCountry;

  /// No description provided for @addYourStory.
  ///
  /// In ar, this message translates to:
  /// **'أضف قصتك'**
  String get addYourStory;

  /// No description provided for @seeAll.
  ///
  /// In ar, this message translates to:
  /// **'عرض الكل'**
  String get seeAll;

  /// No description provided for @categories.
  ///
  /// In ar, this message translates to:
  /// **'الأقسام'**
  String get categories;

  /// No description provided for @categorySales.
  ///
  /// In ar, this message translates to:
  /// **'مشاريع البيع والتقبيل'**
  String get categorySales;

  /// No description provided for @categorySalesHint.
  ///
  /// In ar, this message translates to:
  /// **'مطاعم، محلات، مقاهي'**
  String get categorySalesHint;

  /// No description provided for @categoryPrivate.
  ///
  /// In ar, this message translates to:
  /// **'المشاريع الخاصة'**
  String get categoryPrivate;

  /// No description provided for @categoryPrivateHint.
  ///
  /// In ar, this message translates to:
  /// **'بيانات سرّية بموافقة المالك'**
  String get categoryPrivateHint;

  /// No description provided for @categoryRentals.
  ///
  /// In ar, this message translates to:
  /// **'إيجار وتنازل'**
  String get categoryRentals;

  /// No description provided for @categoryRentalsHint.
  ///
  /// In ar, this message translates to:
  /// **'شقق، فلل، مكاتب، شاليهات'**
  String get categoryRentalsHint;

  /// No description provided for @categoryAuctions.
  ///
  /// In ar, this message translates to:
  /// **'السوم المباشر'**
  String get categoryAuctions;

  /// No description provided for @categoryAuctionsHint.
  ///
  /// In ar, this message translates to:
  /// **'زايد على المشاريع'**
  String get categoryAuctionsHint;

  /// No description provided for @categoryFinance.
  ///
  /// In ar, this message translates to:
  /// **'التمويل والحلول'**
  String get categoryFinance;

  /// No description provided for @categoryFinancingHint.
  ///
  /// In ar, this message translates to:
  /// **'تمويل، تقسيط، حلول للشركات'**
  String get categoryFinancingHint;

  /// No description provided for @categorySold.
  ///
  /// In ar, this message translates to:
  /// **'تم البيع'**
  String get categorySold;

  /// No description provided for @categorySoldHint.
  ///
  /// In ar, this message translates to:
  /// **'صفقات تمّت على إتمام'**
  String get categorySoldHint;

  /// No description provided for @categoryAgencies.
  ///
  /// In ar, this message translates to:
  /// **'الوكالات والتوزيع'**
  String get categoryAgencies;

  /// No description provided for @categoryAgenciesHint.
  ///
  /// In ar, this message translates to:
  /// **'وكالات، موزعين، ومنتجات جملة'**
  String get categoryAgenciesHint;

  /// No description provided for @categorySaudiIndustries.
  ///
  /// In ar, this message translates to:
  /// **'الصناعات والمنتجات السعودية'**
  String get categorySaudiIndustries;

  /// No description provided for @categorySaudiIndustriesHint.
  ///
  /// In ar, this message translates to:
  /// **'مصانع سعودية بتورّد للكويت'**
  String get categorySaudiIndustriesHint;

  /// No description provided for @newTag.
  ///
  /// In ar, this message translates to:
  /// **'جديد'**
  String get newTag;

  /// No description provided for @endingSoonTitle.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =1{مزاد بينتهي خلال ساعة!} =2{مزادين بينتهوا خلال ساعة!} other{{count} مزادات تنتهي خلال ساعة!}}'**
  String endingSoonTitle(int count);

  /// No description provided for @endingSoonSection.
  ///
  /// In ar, this message translates to:
  /// **'سوم ينتهي قريباً'**
  String get endingSoonSection;

  /// No description provided for @bidNow.
  ///
  /// In ar, this message translates to:
  /// **'زايد الحين'**
  String get bidNow;

  /// No description provided for @highestBid.
  ///
  /// In ar, this message translates to:
  /// **'أعلى سوم'**
  String get highestBid;

  /// No description provided for @unitHour.
  ///
  /// In ar, this message translates to:
  /// **'س'**
  String get unitHour;

  /// No description provided for @unitMinute.
  ///
  /// In ar, this message translates to:
  /// **'د'**
  String get unitMinute;

  /// No description provided for @unitSecond.
  ///
  /// In ar, this message translates to:
  /// **'ث'**
  String get unitSecond;

  /// No description provided for @allProjects.
  ///
  /// In ar, this message translates to:
  /// **'كل المشاريع'**
  String get allProjects;

  /// No description provided for @seeAllProjects.
  ///
  /// In ar, this message translates to:
  /// **'عرض كل المشاريع'**
  String get seeAllProjects;

  /// No description provided for @filterAll.
  ///
  /// In ar, this message translates to:
  /// **'الكل'**
  String get filterAll;

  /// No description provided for @filterSale.
  ///
  /// In ar, this message translates to:
  /// **'البيع والتقبيل'**
  String get filterSale;

  /// No description provided for @filterPrivate.
  ///
  /// In ar, this message translates to:
  /// **'الخاصة'**
  String get filterPrivate;

  /// No description provided for @filterRent.
  ///
  /// In ar, this message translates to:
  /// **'إيجار'**
  String get filterRent;

  /// No description provided for @filterAuction.
  ///
  /// In ar, this message translates to:
  /// **'سوم'**
  String get filterAuction;

  /// No description provided for @filterFinancing.
  ///
  /// In ar, this message translates to:
  /// **'التمويل'**
  String get filterFinancing;

  /// No description provided for @filterSold.
  ///
  /// In ar, this message translates to:
  /// **'تم البيع'**
  String get filterSold;

  /// No description provided for @filterAgencies.
  ///
  /// In ar, this message translates to:
  /// **'وكالات'**
  String get filterAgencies;

  /// No description provided for @filterDistributors.
  ///
  /// In ar, this message translates to:
  /// **'موزعين'**
  String get filterDistributors;

  /// No description provided for @filterProducts.
  ///
  /// In ar, this message translates to:
  /// **'منتجات'**
  String get filterProducts;

  /// No description provided for @filterSaudiFactories.
  ///
  /// In ar, this message translates to:
  /// **'مصانع سعودية'**
  String get filterSaudiFactories;

  /// No description provided for @filterPrice.
  ///
  /// In ar, this message translates to:
  /// **'السعر'**
  String get filterPrice;

  /// No description provided for @priceUnder.
  ///
  /// In ar, this message translates to:
  /// **'أقل من {amount}'**
  String priceUnder(String amount);

  /// No description provided for @badgeForSale.
  ///
  /// In ar, this message translates to:
  /// **'للبيع'**
  String get badgeForSale;

  /// No description provided for @badgePrivate.
  ///
  /// In ar, this message translates to:
  /// **'خاص'**
  String get badgePrivate;

  /// No description provided for @badgeFinancing.
  ///
  /// In ar, this message translates to:
  /// **'تمويل'**
  String get badgeFinancing;

  /// No description provided for @badgeAgency.
  ///
  /// In ar, this message translates to:
  /// **'وكالة'**
  String get badgeAgency;

  /// No description provided for @badgeDistributor.
  ///
  /// In ar, this message translates to:
  /// **'موزّع'**
  String get badgeDistributor;

  /// No description provided for @badgeProduct.
  ///
  /// In ar, this message translates to:
  /// **'منتج'**
  String get badgeProduct;

  /// No description provided for @badgeFactory.
  ///
  /// In ar, this message translates to:
  /// **'مصنع'**
  String get badgeFactory;

  /// No description provided for @priceOnRequest.
  ///
  /// In ar, this message translates to:
  /// **'السعر عند التواصل'**
  String get priceOnRequest;

  /// No description provided for @lastBid.
  ///
  /// In ar, this message translates to:
  /// **'آخر سوم {amount}'**
  String lastBid(String amount);

  /// No description provided for @perMonth.
  ///
  /// In ar, this message translates to:
  /// **'شهري'**
  String get perMonth;

  /// No description provided for @perYear.
  ///
  /// In ar, this message translates to:
  /// **'سنوي'**
  String get perYear;

  /// No description provided for @noListingsTitle.
  ///
  /// In ar, this message translates to:
  /// **'ما في إعلانات بهالفلتر'**
  String get noListingsTitle;

  /// No description provided for @noListingsBody.
  ///
  /// In ar, this message translates to:
  /// **'جرّب نوع تاني أو ارفع سقف السعر'**
  String get noListingsBody;

  /// No description provided for @clearFilters.
  ///
  /// In ar, this message translates to:
  /// **'امسح الفلاتر'**
  String get clearFilters;

  /// No description provided for @retry.
  ///
  /// In ar, this message translates to:
  /// **'حاول مرة ثانية'**
  String get retry;

  /// No description provided for @addYourListing.
  ///
  /// In ar, this message translates to:
  /// **'أضف إعلانك'**
  String get addYourListing;

  /// No description provided for @myDeals.
  ///
  /// In ar, this message translates to:
  /// **'صفقاتي'**
  String get myDeals;

  /// No description provided for @messages.
  ///
  /// In ar, this message translates to:
  /// **'الرسائل'**
  String get messages;

  /// No description provided for @listingDetails.
  ///
  /// In ar, this message translates to:
  /// **'تفاصيل الإعلان'**
  String get listingDetails;

  /// No description provided for @auctionDetails.
  ///
  /// In ar, this message translates to:
  /// **'تفاصيل السوم'**
  String get auctionDetails;

  /// No description provided for @priceFilterTitle.
  ///
  /// In ar, this message translates to:
  /// **'حدّد سقف السعر'**
  String get priceFilterTitle;

  /// No description provided for @priceFilterSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'العملة بتتغيّر تلقائياً حسب دولتك'**
  String get priceFilterSubtitle;

  /// No description provided for @priceLessThan.
  ///
  /// In ar, this message translates to:
  /// **'أقل من'**
  String get priceLessThan;

  /// No description provided for @quickPicks.
  ///
  /// In ar, this message translates to:
  /// **'سريع'**
  String get quickPicks;

  /// No description provided for @currency.
  ///
  /// In ar, this message translates to:
  /// **'العملة'**
  String get currency;

  /// No description provided for @applyFilter.
  ///
  /// In ar, this message translates to:
  /// **'تطبيق الفلتر'**
  String get applyFilter;

  /// No description provided for @clearFilter.
  ///
  /// In ar, this message translates to:
  /// **'إلغاء الفلتر'**
  String get clearFilter;

  /// No description provided for @more.
  ///
  /// In ar, this message translates to:
  /// **'المزيد'**
  String get more;

  /// No description provided for @close.
  ///
  /// In ar, this message translates to:
  /// **'إغلاق'**
  String get close;

  /// No description provided for @like.
  ///
  /// In ar, this message translates to:
  /// **'إعجاب'**
  String get like;

  /// No description provided for @viewListing.
  ///
  /// In ar, this message translates to:
  /// **'شوف الإعلان'**
  String get viewListing;

  /// No description provided for @storyReplyHint.
  ///
  /// In ar, this message translates to:
  /// **'رد على الستوري…'**
  String get storyReplyHint;

  /// No description provided for @storyReplySent.
  ///
  /// In ar, this message translates to:
  /// **'انبعت ردّك'**
  String get storyReplySent;

  /// No description provided for @storyReport.
  ///
  /// In ar, this message translates to:
  /// **'الإبلاغ عن القصة'**
  String get storyReport;

  /// No description provided for @storyReported.
  ///
  /// In ar, this message translates to:
  /// **'وصلنا بلاغك، شكراً إلك'**
  String get storyReported;

  /// No description provided for @storyMute.
  ///
  /// In ar, this message translates to:
  /// **'كتم القصص'**
  String get storyMute;

  /// No description provided for @storyMuted.
  ///
  /// In ar, this message translates to:
  /// **'ما رح تشوف قصص {name} بالشريط'**
  String storyMuted(String name);

  /// No description provided for @storyPublished.
  ///
  /// In ar, this message translates to:
  /// **'انشرت قصتك 🎉'**
  String get storyPublished;

  /// No description provided for @storyAddText.
  ///
  /// In ar, this message translates to:
  /// **'نص'**
  String get storyAddText;

  /// No description provided for @storyTextHint.
  ///
  /// In ar, this message translates to:
  /// **'اكتب كلمتين عن إعلانك…'**
  String get storyTextHint;

  /// No description provided for @storySticker.
  ///
  /// In ar, this message translates to:
  /// **'ملصق'**
  String get storySticker;

  /// No description provided for @storyLinkListing.
  ///
  /// In ar, this message translates to:
  /// **'اربط إعلان'**
  String get storyLinkListing;

  /// No description provided for @storyLinkListingHint.
  ///
  /// In ar, this message translates to:
  /// **'اللي بيشوف القصة بيقدر يفتح الإعلان'**
  String get storyLinkListingHint;

  /// No description provided for @storyUnlinkListing.
  ///
  /// In ar, this message translates to:
  /// **'شيل الربط'**
  String get storyUnlinkListing;

  /// No description provided for @storyLinkedTo.
  ///
  /// In ar, this message translates to:
  /// **'مرتبطة بإعلان: {title}'**
  String storyLinkedTo(String title);

  /// No description provided for @storyMusic.
  ///
  /// In ar, this message translates to:
  /// **'موسيقى'**
  String get storyMusic;

  /// No description provided for @storyFromGallery.
  ///
  /// In ar, this message translates to:
  /// **'من المعرض'**
  String get storyFromGallery;

  /// No description provided for @storyAddImage.
  ///
  /// In ar, this message translates to:
  /// **'أضف صورة'**
  String get storyAddImage;

  /// No description provided for @storyPublishNow.
  ///
  /// In ar, this message translates to:
  /// **'نشر الآن ←'**
  String get storyPublishNow;

  /// No description provided for @storyPublishToStory.
  ///
  /// In ar, this message translates to:
  /// **'نشر في قصتك'**
  String get storyPublishToStory;

  /// No description provided for @financingTitle.
  ///
  /// In ar, this message translates to:
  /// **'التمويل والحلول المالية'**
  String get financingTitle;

  /// No description provided for @financingIndividualsHint.
  ///
  /// In ar, this message translates to:
  /// **'تواصل مباشرة مع ممولين أفراد ومندوبي بنوك'**
  String get financingIndividualsHint;

  /// No description provided for @financingCompaniesHint.
  ///
  /// In ar, this message translates to:
  /// **'جهات وشركات بتموّل الشركات والمشاريع'**
  String get financingCompaniesHint;

  /// No description provided for @financingIndividualsTab.
  ///
  /// In ar, this message translates to:
  /// **'الأفراد'**
  String get financingIndividualsTab;

  /// No description provided for @financingCompaniesTab.
  ///
  /// In ar, this message translates to:
  /// **'الشركات'**
  String get financingCompaniesTab;

  /// No description provided for @searchFinanciersHint.
  ///
  /// In ar, this message translates to:
  /// **'ابحث باسم الممول أو البنك…'**
  String get searchFinanciersHint;

  /// No description provided for @searchCompaniesHint.
  ///
  /// In ar, this message translates to:
  /// **'ابحث باسم الشركة أو نوع التمويل…'**
  String get searchCompaniesHint;

  /// No description provided for @financiersCount.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =0{ما في ممولين} =1{ممول واحد متاح} =2{ممولين متاحين} few{{count} ممولين متاحين} other{{count} ممول متاح}}'**
  String financiersCount(int count);

  /// No description provided for @financingCompaniesCount.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =0{ما في جهات تمويل} =1{جهة تمويل وحدة} =2{جهتين تمويل} few{{count} جهات تمويل} other{{count} جهة تمويل}}'**
  String financingCompaniesCount(int count);

  /// No description provided for @financingViaBank.
  ///
  /// In ar, this message translates to:
  /// **'بنك'**
  String get financingViaBank;

  /// No description provided for @financingViaCompany.
  ///
  /// In ar, this message translates to:
  /// **'شركة'**
  String get financingViaCompany;

  /// No description provided for @financingIndividual.
  ///
  /// In ar, this message translates to:
  /// **'فرد'**
  String get financingIndividual;

  /// No description provided for @financingTagCompanies.
  ///
  /// In ar, this message translates to:
  /// **'شركات'**
  String get financingTagCompanies;

  /// No description provided for @advertiserDetails.
  ///
  /// In ar, this message translates to:
  /// **'تفاصيل المعلن'**
  String get advertiserDetails;

  /// No description provided for @noFinanciersTitle.
  ///
  /// In ar, this message translates to:
  /// **'ما لقينا معلنين'**
  String get noFinanciersTitle;

  /// No description provided for @noFinanciersBody.
  ///
  /// In ar, this message translates to:
  /// **'جرّب كلمة تانية أو غيّر الدولة والمدينة'**
  String get noFinanciersBody;

  /// No description provided for @resetFilter.
  ///
  /// In ar, this message translates to:
  /// **'مسح الفلتر'**
  String get resetFilter;

  /// No description provided for @filterAdvertisers.
  ///
  /// In ar, this message translates to:
  /// **'فلترة المعلنين'**
  String get filterAdvertisers;

  /// No description provided for @filterAdvertisersHint.
  ///
  /// In ar, this message translates to:
  /// **'اختر الدولة والمدينة اللي بدك تشوف معلنينها'**
  String get filterAdvertisersHint;

  /// No description provided for @showAdvertisers.
  ///
  /// In ar, this message translates to:
  /// **'عرض المعلنين'**
  String get showAdvertisers;

  /// No description provided for @allCities.
  ///
  /// In ar, this message translates to:
  /// **'كل المدن'**
  String get allCities;

  /// No description provided for @clear.
  ///
  /// In ar, this message translates to:
  /// **'مسح'**
  String get clear;

  /// No description provided for @financingTypeLabel.
  ///
  /// In ar, this message translates to:
  /// **'نوع التمويل'**
  String get financingTypeLabel;

  /// No description provided for @individualFinancing.
  ///
  /// In ar, this message translates to:
  /// **'تمويل أفراد'**
  String get individualFinancing;

  /// No description provided for @companyFinancing.
  ///
  /// In ar, this message translates to:
  /// **'تمويل شركات'**
  String get companyFinancing;

  /// No description provided for @financesVia.
  ///
  /// In ar, this message translates to:
  /// **'يموّل عن طريق'**
  String get financesVia;

  /// No description provided for @employer.
  ///
  /// In ar, this message translates to:
  /// **'جهة العمل'**
  String get employer;

  /// No description provided for @companySizes.
  ///
  /// In ar, this message translates to:
  /// **'حجم الشركات'**
  String get companySizes;

  /// No description provided for @license.
  ///
  /// In ar, this message translates to:
  /// **'الترخيص'**
  String get license;

  /// No description provided for @phoneNumber.
  ///
  /// In ar, this message translates to:
  /// **'رقم الجوال'**
  String get phoneNumber;

  /// No description provided for @cityAndCountry.
  ///
  /// In ar, this message translates to:
  /// **'المدينة والدولة'**
  String get cityAndCountry;

  /// No description provided for @adDate.
  ///
  /// In ar, this message translates to:
  /// **'تاريخ الإعلان'**
  String get adDate;

  /// No description provided for @adText.
  ///
  /// In ar, this message translates to:
  /// **'نص الإعلان'**
  String get adText;

  /// No description provided for @contactViaChat.
  ///
  /// In ar, this message translates to:
  /// **'تواصل عبر الشات'**
  String get contactViaChat;

  /// No description provided for @contactViaWhatsApp.
  ///
  /// In ar, this message translates to:
  /// **'تواصل عبر واتساب'**
  String get contactViaWhatsApp;

  /// No description provided for @financingWhatsAppMessage.
  ///
  /// In ar, this message translates to:
  /// **'مرحبا {name}، شفت إعلان التمويل تبعك على إتمام وحابب أستفسر.'**
  String financingWhatsAppMessage(String name);

  /// No description provided for @whatsAppUnavailable.
  ///
  /// In ar, this message translates to:
  /// **'ما قدرنا نفتح واتساب على جهازك'**
  String get whatsAppUnavailable;

  /// No description provided for @projectCategory.
  ///
  /// In ar, this message translates to:
  /// **'{key, select, restaurant{مطاعم} cafe{مقاهي} women_salon{صالونات كوافير} men_salon{صالونات رجال} company{شركات} factory{مصانع} shop{محلات} jewelry{مجوهرات} chalet{شاليهات} project{مشاريع} bakery{مخابز} kitchen{مطابخ} central_kitchen{مطابخ مركزية} platform{منصات إلكترونية} gym{نوادي وصالات رياضية} flowers{ورد} perfumes{عطور وبخور} office{مكاتب} clinic{عيادات طبية} license{رخص تجارية} juice{عصائر} vacant_shop{خلو} clothes{ملابس} grocery{بقالة} sweets{حلويات} contracting{مقاولات} carpentry{منجرة} health_institute{معاهد صحية وعلاج طبيعي} produce{خضار وفواكه} refreshments{المرطبات} electronics{إلكترونيات} animals{حيوانات} distinctive_plates{اللوحات المميزة} other{أخرى} car_wash{غسيل سيارات} cars{سيارات}}'**
  String projectCategory(String key);

  /// No description provided for @projectCategoryShort.
  ///
  /// In ar, this message translates to:
  /// **'{key, select, restaurant{مطاعم} cafe{مقاهي} women_salon{كوافير نساء} men_salon{كوافير رجال} company{شركات} factory{مصانع} shop{محلات} jewelry{مجوهرات} chalet{شاليهات} project{مشاريع} bakery{مخابز} kitchen{مطابخ} central_kitchen{مطابخ مركزية} platform{منصات إلكترونية} gym{نوادي رياضية} flowers{ورد} perfumes{عطور وبخور} office{مكاتب} clinic{عيادات طبية} license{رخص تجارية} juice{عصائر} vacant_shop{خلو} clothes{ملابس} grocery{بقالة} sweets{حلويات} contracting{مقاولات} carpentry{منجرة} health_institute{معاهد صحية} produce{خضار وفواكه} refreshments{مرطبات} electronics{إلكترونيات} animals{حيوانات} distinctive_plates{اللوحات المميزة} other{أخرى} car_wash{غسيل سيارات} cars{سيارات}}'**
  String projectCategoryShort(String key);

  /// No description provided for @projectsCount.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =0{ما في مشاريع} =1{مشروع واحد} =2{مشروعين} few{{formatted} مشاريع} other{{formatted} مشروع}}'**
  String projectsCount(int count, String formatted);

  /// No description provided for @projectsSectionsCount.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =1{قسم واحد} =2{قسمين} few{{count} أقسام} other{{count} قسم}}'**
  String projectsSectionsCount(int count);

  /// No description provided for @allTypes.
  ///
  /// In ar, this message translates to:
  /// **'كل الأنواع'**
  String get allTypes;

  /// No description provided for @projectsSearchHint.
  ///
  /// In ar, this message translates to:
  /// **'ابحث بالاسم، المدينة أو رقم الإعلان…'**
  String get projectsSearchHint;

  /// No description provided for @filter.
  ///
  /// In ar, this message translates to:
  /// **'فلتر'**
  String get filter;

  /// No description provided for @sortBy.
  ///
  /// In ar, this message translates to:
  /// **'ترتيب'**
  String get sortBy;

  /// No description provided for @sortNewest.
  ///
  /// In ar, this message translates to:
  /// **'الأحدث'**
  String get sortNewest;

  /// No description provided for @sortPriceLow.
  ///
  /// In ar, this message translates to:
  /// **'الأقل سعراً'**
  String get sortPriceLow;

  /// No description provided for @sortPriceHigh.
  ///
  /// In ar, this message translates to:
  /// **'الأعلى سعراً'**
  String get sortPriceHigh;

  /// No description provided for @sortMostViewed.
  ///
  /// In ar, this message translates to:
  /// **'الأكثر مشاهدة'**
  String get sortMostViewed;

  /// No description provided for @noProjectsTitle.
  ///
  /// In ar, this message translates to:
  /// **'ما لقينا مشاريع'**
  String get noProjectsTitle;

  /// No description provided for @noProjectsBody.
  ///
  /// In ar, this message translates to:
  /// **'جرّب كلمة تانية أو خفّف الفلتر'**
  String get noProjectsBody;

  /// No description provided for @filterTitle.
  ///
  /// In ar, this message translates to:
  /// **'الفلتر'**
  String get filterTitle;

  /// No description provided for @filterSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'حدّد اللي بدك ياه وبنطلعلك النتائج'**
  String get filterSubtitle;

  /// No description provided for @filterSections.
  ///
  /// In ar, this message translates to:
  /// **'الأقسام'**
  String get filterSections;

  /// No description provided for @filterSectionsHint.
  ///
  /// In ar, this message translates to:
  /// **'كل الأقسام ({count}) · بتقدر تختار أكتر من قسم'**
  String filterSectionsHint(int count);

  /// No description provided for @filterCountryHint.
  ///
  /// In ar, this message translates to:
  /// **'العملة بتتغيّر حسب الدولة'**
  String get filterCountryHint;

  /// No description provided for @filterCitiesOf.
  ///
  /// In ar, this message translates to:
  /// **'مدن {country}'**
  String filterCitiesOf(String country);

  /// No description provided for @chooseCountryFirst.
  ///
  /// In ar, this message translates to:
  /// **'اختر الدولة أول عشان تطلعلك مدنها'**
  String get chooseCountryFirst;

  /// No description provided for @priceCapLabel.
  ///
  /// In ar, this message translates to:
  /// **'أقل من {amount} {currency}'**
  String priceCapLabel(String amount, String currency);

  /// No description provided for @priceCapOff.
  ///
  /// In ar, this message translates to:
  /// **'بدون سقف للسعر'**
  String get priceCapOff;

  /// No description provided for @priceCapHint.
  ///
  /// In ar, this message translates to:
  /// **'السعر بعملة الدولة المختارة · اضغط ✎ لتعدّل المبلغ'**
  String get priceCapHint;

  /// No description provided for @editAmount.
  ///
  /// In ar, this message translates to:
  /// **'تعديل المبلغ'**
  String get editAmount;

  /// No description provided for @verifiedOnlyTitle.
  ///
  /// In ar, this message translates to:
  /// **'المعلنين الموثوقين فقط ✓'**
  String get verifiedOnlyTitle;

  /// No description provided for @verifiedOnlyHint.
  ///
  /// In ar, this message translates to:
  /// **'إعلانات من حسابات موثّقة بالهوية والسجل التجاري'**
  String get verifiedOnlyHint;

  /// No description provided for @showProjectsCount.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =0{ما في نتائج} =1{عرض مشروع واحد} =2{عرض مشروعين} few{عرض {formatted} مشاريع} other{عرض {formatted} مشروع}}'**
  String showProjectsCount(int count, String formatted);

  /// No description provided for @showResults.
  ///
  /// In ar, this message translates to:
  /// **'عرض النتائج'**
  String get showResults;

  /// No description provided for @clearAll.
  ///
  /// In ar, this message translates to:
  /// **'مسح الكل'**
  String get clearAll;

  /// No description provided for @sellerSection.
  ///
  /// In ar, this message translates to:
  /// **'المعلن'**
  String get sellerSection;

  /// No description provided for @verifiedMemberSince.
  ///
  /// In ar, this message translates to:
  /// **'موثّق · عضو منذ {year}'**
  String verifiedMemberSince(String year);

  /// No description provided for @memberSince.
  ///
  /// In ar, this message translates to:
  /// **'عضو منذ {year}'**
  String memberSince(String year);

  /// No description provided for @sellerProfile.
  ///
  /// In ar, this message translates to:
  /// **'بروفايل البائع'**
  String get sellerProfile;

  /// No description provided for @chatWithSeller.
  ///
  /// In ar, this message translates to:
  /// **'شات مع المعلن'**
  String get chatWithSeller;

  /// No description provided for @adNumber.
  ///
  /// In ar, this message translates to:
  /// **'رقم الإعلان'**
  String get adNumber;

  /// No description provided for @viewsLabel.
  ///
  /// In ar, this message translates to:
  /// **'مشاهدة'**
  String get viewsLabel;

  /// No description provided for @askingPrice.
  ///
  /// In ar, this message translates to:
  /// **'السعر المطلوب'**
  String get askingPrice;

  /// No description provided for @negotiable.
  ///
  /// In ar, this message translates to:
  /// **'قابل للتفاوض'**
  String get negotiable;

  /// No description provided for @projectStatus.
  ///
  /// In ar, this message translates to:
  /// **'حالة المشروع'**
  String get projectStatus;

  /// No description provided for @projectStage.
  ///
  /// In ar, this message translates to:
  /// **'مرحلة المشروع'**
  String get projectStage;

  /// No description provided for @stageStopped.
  ///
  /// In ar, this message translates to:
  /// **'واقف'**
  String get stageStopped;

  /// No description provided for @stagePartial.
  ///
  /// In ar, this message translates to:
  /// **'تشغيل جزئي'**
  String get stagePartial;

  /// No description provided for @stageOperating.
  ///
  /// In ar, this message translates to:
  /// **'تشغيل فعلي'**
  String get stageOperating;

  /// No description provided for @offeredShare.
  ///
  /// In ar, this message translates to:
  /// **'نسبة الحصة المعروضة'**
  String get offeredShare;

  /// No description provided for @shareFull.
  ///
  /// In ar, this message translates to:
  /// **'{percent}% · بيع كامل'**
  String shareFull(int percent);

  /// No description provided for @sharePartial.
  ///
  /// In ar, this message translates to:
  /// **'{percent}% · بيع جزئي'**
  String sharePartial(int percent);

  /// No description provided for @rentTitle.
  ///
  /// In ar, this message translates to:
  /// **'الإيجار والعقد'**
  String get rentTitle;

  /// No description provided for @annualRent.
  ///
  /// In ar, this message translates to:
  /// **'الإيجار السنوي'**
  String get annualRent;

  /// No description provided for @contractRemaining.
  ///
  /// In ar, this message translates to:
  /// **'مدة العقد المتبقية'**
  String get contractRemaining;

  /// No description provided for @rentRemaining.
  ///
  /// In ar, this message translates to:
  /// **'باقي لانتهاء الإيجار السنوي'**
  String get rentRemaining;

  /// No description provided for @hostingTitle.
  ///
  /// In ar, this message translates to:
  /// **'الاستضافة والتكاليف'**
  String get hostingTitle;

  /// No description provided for @hostingAnnual.
  ///
  /// In ar, this message translates to:
  /// **'تكلفة السيرفرات السنوية'**
  String get hostingAnnual;

  /// No description provided for @prepaidSubscriptions.
  ///
  /// In ar, this message translates to:
  /// **'اشتراكات مدفوعة مقدماً'**
  String get prepaidSubscriptions;

  /// No description provided for @hostingRemaining.
  ///
  /// In ar, this message translates to:
  /// **'باقي لتجديد الاستضافة'**
  String get hostingRemaining;

  /// No description provided for @monthsLeft.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =0{انتهت المدة} =1{باقي شهر} =2{باقي شهرين} few{باقي {count} أشهر} other{باقي {count} شهر}}'**
  String monthsLeft(int count);

  /// No description provided for @endsOn.
  ///
  /// In ar, this message translates to:
  /// **'ينتهي {date}'**
  String endsOn(String date);

  /// No description provided for @expiredOn.
  ///
  /// In ar, this message translates to:
  /// **'انتهت {date}'**
  String expiredOn(String date);

  /// No description provided for @paidMonths.
  ///
  /// In ar, this message translates to:
  /// **'مدفوع {paid} من {total} شهر'**
  String paidMonths(int paid, int total);

  /// No description provided for @fullDescription.
  ///
  /// In ar, this message translates to:
  /// **'الوصف الكامل'**
  String get fullDescription;

  /// No description provided for @saleIncludes.
  ///
  /// In ar, this message translates to:
  /// **'يشمل البيع'**
  String get saleIncludes;

  /// No description provided for @saleReason.
  ///
  /// In ar, this message translates to:
  /// **'سبب البيع'**
  String get saleReason;

  /// No description provided for @licenses.
  ///
  /// In ar, this message translates to:
  /// **'التراخيص'**
  String get licenses;

  /// No description provided for @licenseActive.
  ///
  /// In ar, this message translates to:
  /// **'ساري'**
  String get licenseActive;

  /// No description provided for @licenseInactive.
  ///
  /// In ar, this message translates to:
  /// **'غير ساري'**
  String get licenseInactive;

  /// No description provided for @attachedDocuments.
  ///
  /// In ar, this message translates to:
  /// **'المستندات المرفقة من البائع'**
  String get attachedDocuments;

  /// No description provided for @filesCount.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =1{ملف واحد} =2{ملفين} few{{count} ملفات} other{{count} ملف}}'**
  String filesCount(int count);

  /// No description provided for @viewFile.
  ///
  /// In ar, this message translates to:
  /// **'عرض'**
  String get viewFile;

  /// No description provided for @documentImage.
  ///
  /// In ar, this message translates to:
  /// **'صورة'**
  String get documentImage;

  /// No description provided for @mapLocation.
  ///
  /// In ar, this message translates to:
  /// **'الموقع على الخريطة'**
  String get mapLocation;

  /// No description provided for @openInMaps.
  ///
  /// In ar, this message translates to:
  /// **'فتح في الخرائط'**
  String get openInMaps;

  /// No description provided for @reportAd.
  ///
  /// In ar, this message translates to:
  /// **'الإبلاغ عن الإعلان'**
  String get reportAd;

  /// No description provided for @callAction.
  ///
  /// In ar, this message translates to:
  /// **'اتصال'**
  String get callAction;

  /// No description provided for @whatsappAction.
  ///
  /// In ar, this message translates to:
  /// **'واتساب'**
  String get whatsappAction;

  /// No description provided for @chatAction.
  ///
  /// In ar, this message translates to:
  /// **'تواصل بالشات'**
  String get chatAction;

  /// No description provided for @favoriteAdded.
  ///
  /// In ar, this message translates to:
  /// **'انضاف للمفضلة'**
  String get favoriteAdded;

  /// No description provided for @favoriteRemoved.
  ///
  /// In ar, this message translates to:
  /// **'انشال من المفضلة'**
  String get favoriteRemoved;

  /// No description provided for @linkCopied.
  ///
  /// In ar, this message translates to:
  /// **'تم نسخ رابط الإعلان'**
  String get linkCopied;

  /// No description provided for @share.
  ///
  /// In ar, this message translates to:
  /// **'مشاركة'**
  String get share;

  /// No description provided for @favorite.
  ///
  /// In ar, this message translates to:
  /// **'المفضلة'**
  String get favorite;

  /// No description provided for @projectWhatsAppMessage.
  ///
  /// In ar, this message translates to:
  /// **'مرحبا، شفت إعلانك «{title}» (#{number}) على إتمام وحابب أستفسر.'**
  String projectWhatsAppMessage(String title, String number);

  /// No description provided for @reportTitle.
  ///
  /// In ar, this message translates to:
  /// **'ليش بدك تبلّغ عن الإعلان؟'**
  String get reportTitle;

  /// No description provided for @reportWrongInfo.
  ///
  /// In ar, this message translates to:
  /// **'معلومات غير صحيحة'**
  String get reportWrongInfo;

  /// No description provided for @reportDuplicate.
  ///
  /// In ar, this message translates to:
  /// **'إعلان مكرر'**
  String get reportDuplicate;

  /// No description provided for @reportSold.
  ///
  /// In ar, this message translates to:
  /// **'المشروع انباع'**
  String get reportSold;

  /// No description provided for @reportScam.
  ///
  /// In ar, this message translates to:
  /// **'احتيال أو نصب'**
  String get reportScam;

  /// No description provided for @reportOtherReason.
  ///
  /// In ar, this message translates to:
  /// **'سبب آخر'**
  String get reportOtherReason;

  /// No description provided for @reportSent.
  ///
  /// In ar, this message translates to:
  /// **'وصلنا بلاغك، شكراً إلك'**
  String get reportSent;

  /// No description provided for @sendReport.
  ///
  /// In ar, this message translates to:
  /// **'إرسال البلاغ'**
  String get sendReport;

  /// No description provided for @callUnavailable.
  ///
  /// In ar, this message translates to:
  /// **'ما قدرنا نفتح الاتصال'**
  String get callUnavailable;

  /// No description provided for @mapsUnavailable.
  ///
  /// In ar, this message translates to:
  /// **'ما قدرنا نفتح الخرائط'**
  String get mapsUnavailable;

  /// No description provided for @documentUnavailable.
  ///
  /// In ar, this message translates to:
  /// **'الملف لسا مش متاح'**
  String get documentUnavailable;

  /// No description provided for @sortEndingSoon.
  ///
  /// In ar, this message translates to:
  /// **'ينتهي قريبًا'**
  String get sortEndingSoon;

  /// No description provided for @endingSoonBadge.
  ///
  /// In ar, this message translates to:
  /// **'ينتهي قريباً'**
  String get endingSoonBadge;

  /// No description provided for @endingSoonFilterHint.
  ///
  /// In ar, this message translates to:
  /// **'اعرض السوم اللي باقي على نهايته أقل من 24 ساعة'**
  String get endingSoonFilterHint;

  /// No description provided for @auctionsTitle.
  ///
  /// In ar, this message translates to:
  /// **'السوم المباشر'**
  String get auctionsTitle;

  /// No description provided for @auctionsCount.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =0{ما في سوم شغّال} =1{سوم واحد شغّال} =2{سومين شغّالين} few{{formatted} سومات شغّالة} other{{formatted} سوم شغّال}}'**
  String auctionsCount(int count, String formatted);

  /// No description provided for @allSections.
  ///
  /// In ar, this message translates to:
  /// **'كل الأقسام'**
  String get allSections;

  /// No description provided for @auctionsFilterTitle.
  ///
  /// In ar, this message translates to:
  /// **'فلتر السوم'**
  String get auctionsFilterTitle;

  /// No description provided for @auctionsFilterSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'حدّد القسم والدولة والسعر وبنطلعلك السوم الشغّال'**
  String get auctionsFilterSubtitle;

  /// No description provided for @showAuctionsCount.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =0{ما في نتائج} =1{عرض سوم واحد} =2{عرض سومين} few{عرض {formatted} سومات} other{عرض {formatted} سوم}}'**
  String showAuctionsCount(int count, String formatted);

  /// No description provided for @noAuctionsTitle.
  ///
  /// In ar, this message translates to:
  /// **'ما لقينا سوم'**
  String get noAuctionsTitle;

  /// No description provided for @highestBidCaption.
  ///
  /// In ar, this message translates to:
  /// **'أعلى سوم · {currency}'**
  String highestBidCaption(String currency);

  /// No description provided for @liveAuction.
  ///
  /// In ar, this message translates to:
  /// **'سوم مباشر'**
  String get liveAuction;

  /// No description provided for @currentBid.
  ///
  /// In ar, this message translates to:
  /// **'السوم الحالي'**
  String get currentBid;

  /// No description provided for @auctionDetailsTitle.
  ///
  /// In ar, this message translates to:
  /// **'تفاصيل السوم'**
  String get auctionDetailsTitle;

  /// No description provided for @auctionEndsIn.
  ///
  /// In ar, this message translates to:
  /// **'ينتهي السوم خلال'**
  String get auctionEndsIn;

  /// No description provided for @auctionEnded.
  ///
  /// In ar, this message translates to:
  /// **'انتهى السوم'**
  String get auctionEnded;

  /// No description provided for @unitDay.
  ///
  /// In ar, this message translates to:
  /// **'يوم'**
  String get unitDay;

  /// No description provided for @unitHourFull.
  ///
  /// In ar, this message translates to:
  /// **'ساعة'**
  String get unitHourFull;

  /// No description provided for @unitMinuteFull.
  ///
  /// In ar, this message translates to:
  /// **'دقيقة'**
  String get unitMinuteFull;

  /// No description provided for @unitSecondFull.
  ///
  /// In ar, this message translates to:
  /// **'ثانية'**
  String get unitSecondFull;

  /// No description provided for @openingPrice.
  ///
  /// In ar, this message translates to:
  /// **'سعر الافتتاح {amount}'**
  String openingPrice(String amount);

  /// No description provided for @minIncrement.
  ///
  /// In ar, this message translates to:
  /// **'أقل زيادة'**
  String get minIncrement;

  /// No description provided for @bidsCountLabel.
  ///
  /// In ar, this message translates to:
  /// **'عدد السومات'**
  String get bidsCountLabel;

  /// No description provided for @biddersLabel.
  ///
  /// In ar, this message translates to:
  /// **'المزايدين'**
  String get biddersLabel;

  /// No description provided for @bidsCount.
  ///
  /// In ar, this message translates to:
  /// **'{count} سوم'**
  String bidsCount(int count);

  /// No description provided for @biddersCount.
  ///
  /// In ar, this message translates to:
  /// **'{count} مزايد'**
  String biddersCount(int count);

  /// No description provided for @bidHistory.
  ///
  /// In ar, this message translates to:
  /// **'سجل السوم'**
  String get bidHistory;

  /// No description provided for @topBid.
  ///
  /// In ar, this message translates to:
  /// **'الأعلى'**
  String get topBid;

  /// No description provided for @placeBid.
  ///
  /// In ar, this message translates to:
  /// **'قدّم سومك'**
  String get placeBid;

  /// No description provided for @currentBidTop.
  ///
  /// In ar, this message translates to:
  /// **'السوم الحالي (الأعلى)'**
  String get currentBidTop;

  /// No description provided for @minAllowedIncrement.
  ///
  /// In ar, this message translates to:
  /// **'أقل زيادة مسموحة'**
  String get minAllowedIncrement;

  /// No description provided for @minAllowedBid.
  ///
  /// In ar, this message translates to:
  /// **'أقل مبلغ تقدر تسومه'**
  String get minAllowedBid;

  /// No description provided for @yourBidAmount.
  ///
  /// In ar, this message translates to:
  /// **'مبلغ سومك'**
  String get yourBidAmount;

  /// No description provided for @bidHint.
  ///
  /// In ar, this message translates to:
  /// **'لازم يكون سومك أعلى من السوم الحالي بـ {amount} على الأقل'**
  String bidHint(String amount);

  /// No description provided for @bidTooLow.
  ///
  /// In ar, this message translates to:
  /// **'المبلغ أقل من المسموح. ما بنقبل سوم أقل من {amount}، ارفع المبلغ وجرّب مرة ثانية'**
  String bidTooLow(String amount);

  /// No description provided for @bidValid.
  ///
  /// In ar, this message translates to:
  /// **'مبلغ صحيح · سومك رح يصير الأعلى بالمزاد'**
  String get bidValid;

  /// No description provided for @confirmBid.
  ///
  /// In ar, this message translates to:
  /// **'تأكيد السوم'**
  String get confirmBid;

  /// No description provided for @bidCommitment.
  ///
  /// In ar, this message translates to:
  /// **'بالضغط على تأكيد السوم، أنت ملتزم بالشراء إذا رسى السوم عليك'**
  String get bidCommitment;

  /// No description provided for @bidThanksTitle.
  ///
  /// In ar, this message translates to:
  /// **'شكراً لإضافة سومك!'**
  String get bidThanksTitle;

  /// No description provided for @bidThanksBody.
  ///
  /// In ar, this message translates to:
  /// **'سومك انضاف بنجاح وصار هو الأعلى حالياً على الإعلان. رح نبلّغك فوراً إذا حدا سام أعلى منك.'**
  String get bidThanksBody;

  /// No description provided for @yourBid.
  ///
  /// In ar, this message translates to:
  /// **'سومك'**
  String get yourBid;

  /// No description provided for @done.
  ///
  /// In ar, this message translates to:
  /// **'تمام'**
  String get done;

  /// No description provided for @followAuction.
  ///
  /// In ar, this message translates to:
  /// **'متابعة السوم'**
  String get followAuction;

  /// No description provided for @bidderAnonymous.
  ///
  /// In ar, this message translates to:
  /// **'مزايد {number}'**
  String bidderAnonymous(String number);

  /// No description provided for @rentCategory.
  ///
  /// In ar, this message translates to:
  /// **'{key, select, apartment{شقق} villa{فيلا} land{أراضي} chalet{شاليهات} room{غرف} shop{محلات} other{أخرى}}'**
  String rentCategory(String key);

  /// No description provided for @rentDuration.
  ///
  /// In ar, this message translates to:
  /// **'{key, select, daily{يومي} monthly{شهري} yearly{سنوي} other{-}}'**
  String rentDuration(String key);

  /// No description provided for @rentUnit.
  ///
  /// In ar, this message translates to:
  /// **'{key, select, daily{يوم} nightly{ليلة} monthly{شهر} yearly{سنة} other{-}}'**
  String rentUnit(String key);

  /// No description provided for @pricePer.
  ///
  /// In ar, this message translates to:
  /// **'{currency} / {unit}'**
  String pricePer(String currency, String unit);

  /// No description provided for @rentalsTitle.
  ///
  /// In ar, this message translates to:
  /// **'الإيجار'**
  String get rentalsTitle;

  /// No description provided for @rentalsCount.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =0{ما في إعلانات} =1{إعلان واحد} =2{إعلانين} few{{formatted} إعلانات} other{{formatted} إعلان}}'**
  String rentalsCount(int count, String formatted);

  /// No description provided for @allRentSections.
  ///
  /// In ar, this message translates to:
  /// **'كل أقسام الإيجار'**
  String get allRentSections;

  /// No description provided for @rentFilterTitle.
  ///
  /// In ar, this message translates to:
  /// **'فلتر الإيجار'**
  String get rentFilterTitle;

  /// No description provided for @rentFilterSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'حدّد القسم والمدة والسعر وبنطلعلك الإيجارات'**
  String get rentFilterSubtitle;

  /// No description provided for @rentSections.
  ///
  /// In ar, this message translates to:
  /// **'أقسام الإيجار'**
  String get rentSections;

  /// No description provided for @rentSectionsHint.
  ///
  /// In ar, this message translates to:
  /// **'{count} أقسام · بتقدر تختار أكثر من قسم'**
  String rentSectionsHint(int count);

  /// No description provided for @rentDurations.
  ///
  /// In ar, this message translates to:
  /// **'مدة الإيجار'**
  String get rentDurations;

  /// No description provided for @rentDurationsHint.
  ///
  /// In ar, this message translates to:
  /// **'بتقدر تختار أكثر من مدة'**
  String get rentDurationsHint;

  /// No description provided for @showRentalsCount.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =0{ما في نتائج} =1{عرض إعلان واحد} =2{عرض إعلانين} few{عرض {formatted} إعلانات} other{عرض {formatted} إعلان}}'**
  String showRentalsCount(int count, String formatted);

  /// No description provided for @noRentalsTitle.
  ///
  /// In ar, this message translates to:
  /// **'ما لقينا إيجارات'**
  String get noRentalsTitle;

  /// No description provided for @rentPrice.
  ///
  /// In ar, this message translates to:
  /// **'سعر الإيجار'**
  String get rentPrice;

  /// No description provided for @rentOptionsCount.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =1{خيار واحد} =2{خيارين} few{{count} خيارات} other{{count} خيار}}'**
  String rentOptionsCount(int count);

  /// No description provided for @rentOptionsHint.
  ///
  /// In ar, this message translates to:
  /// **'المدد اللي حددها المعلن'**
  String get rentOptionsHint;

  /// No description provided for @amenities.
  ///
  /// In ar, this message translates to:
  /// **'المرافق والمزايا'**
  String get amenities;

  /// No description provided for @rentTerms.
  ///
  /// In ar, this message translates to:
  /// **'شروط الإيجار'**
  String get rentTerms;

  /// No description provided for @rentBadge.
  ///
  /// In ar, this message translates to:
  /// **'إيجار'**
  String get rentBadge;

  /// No description provided for @rentWhatsAppMessage.
  ///
  /// In ar, this message translates to:
  /// **'مرحبا، شفت إعلان الإيجار «{title}» (#{number}) على إتمام وحابب أستفسر.'**
  String rentWhatsAppMessage(String title, String number);

  /// No description provided for @privateProjectsTitle.
  ///
  /// In ar, this message translates to:
  /// **'المشاريع الخاصة'**
  String get privateProjectsTitle;

  /// No description provided for @privateProjectsCount.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =0{ما في مشاريع خاصة} =1{مشروع خاص واحد} =2{مشروعين خاصين} few{{formatted} مشاريع خاصة} other{{formatted} مشروع خاص}}'**
  String privateProjectsCount(int count, String formatted);

  /// No description provided for @privateFilterTitle.
  ///
  /// In ar, this message translates to:
  /// **'فلتر المشاريع الخاصة'**
  String get privateFilterTitle;

  /// No description provided for @showPrivateCount.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =0{ما في نتائج} =1{عرض مشروع خاص واحد} other{عرض {formatted} مشروع خاص}}'**
  String showPrivateCount(int count, String formatted);

  /// No description provided for @soldTitle.
  ///
  /// In ar, this message translates to:
  /// **'تم البيع'**
  String get soldTitle;

  /// No description provided for @soldCount.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =0{ما في مشاريع مباعة} =1{مشروع مباع واحد} =2{مشروعين مباعين} few{{formatted} مشاريع مباعة} other{{formatted} مشروع مباع}}'**
  String soldCount(int count, String formatted);

  /// No description provided for @soldFilterTitle.
  ///
  /// In ar, this message translates to:
  /// **'فلتر المشاريع المباعة'**
  String get soldFilterTitle;

  /// No description provided for @showSoldCount.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =0{ما في نتائج} =1{عرض مشروع مباع واحد} other{عرض {formatted} مشروع مباع}}'**
  String showSoldCount(int count, String formatted);

  /// No description provided for @privateBadge.
  ///
  /// In ar, this message translates to:
  /// **'مشروع خاص'**
  String get privateBadge;

  /// No description provided for @soldBadge.
  ///
  /// In ar, this message translates to:
  /// **'مباع'**
  String get soldBadge;

  /// No description provided for @soldSealCaption.
  ///
  /// In ar, this message translates to:
  /// **'SOLD · ETMAM'**
  String get soldSealCaption;

  /// No description provided for @soldPriceCaption.
  ///
  /// In ar, this message translates to:
  /// **'سعر البيع · {currency}'**
  String soldPriceCaption(String currency);

  /// No description provided for @lockedPhotosTitle.
  ///
  /// In ar, this message translates to:
  /// **'الصور مقفولة'**
  String get lockedPhotosTitle;

  /// No description provided for @lockedPhotosBody.
  ///
  /// In ar, this message translates to:
  /// **'تواصل مع المعلن عشان تشوفها'**
  String get lockedPhotosBody;

  /// No description provided for @projectDescription.
  ///
  /// In ar, this message translates to:
  /// **'وصف المشروع'**
  String get projectDescription;

  /// No description provided for @rememberMe.
  ///
  /// In ar, this message translates to:
  /// **'تذكّرني'**
  String get rememberMe;

  /// No description provided for @noAccount.
  ///
  /// In ar, this message translates to:
  /// **'ما عندك حساب؟  '**
  String get noAccount;

  /// No description provided for @createNewAccountLink.
  ///
  /// In ar, this message translates to:
  /// **'أنشئ حساب جديد'**
  String get createNewAccountLink;

  /// No description provided for @sellerListingsTitle.
  ///
  /// In ar, this message translates to:
  /// **'إعلانات البائع'**
  String get sellerListingsTitle;

  /// No description provided for @sellerLocation.
  ///
  /// In ar, this message translates to:
  /// **'{country} · {city}'**
  String sellerLocation(String country, String city);

  /// No description provided for @ratingsCountParen.
  ///
  /// In ar, this message translates to:
  /// **'({count} تقييم)'**
  String ratingsCountParen(int count);

  /// No description provided for @ratingsCount.
  ///
  /// In ar, this message translates to:
  /// **'{count} تقييم'**
  String ratingsCount(int count);

  /// No description provided for @statActiveListings.
  ///
  /// In ar, this message translates to:
  /// **'إعلان نشط'**
  String get statActiveListings;

  /// No description provided for @statCompletedDeals.
  ///
  /// In ar, this message translates to:
  /// **'صفقة تمت'**
  String get statCompletedDeals;

  /// No description provided for @statHandovers.
  ///
  /// In ar, this message translates to:
  /// **'تقبيل'**
  String get statHandovers;

  /// No description provided for @chatWithSellerAction.
  ///
  /// In ar, this message translates to:
  /// **'تواصل بالشات'**
  String get chatWithSellerAction;

  /// No description provided for @trustResponseRate.
  ///
  /// In ar, this message translates to:
  /// **'معدل الرد'**
  String get trustResponseRate;

  /// No description provided for @trustResponseTime.
  ///
  /// In ar, this message translates to:
  /// **'سرعة الرد'**
  String get trustResponseTime;

  /// No description provided for @trustIdentity.
  ///
  /// In ar, this message translates to:
  /// **'هوية المعلن'**
  String get trustIdentity;

  /// No description provided for @identityVerified.
  ///
  /// In ar, this message translates to:
  /// **'موثّق'**
  String get identityVerified;

  /// No description provided for @identityNotVerified.
  ///
  /// In ar, this message translates to:
  /// **'غير موثّق'**
  String get identityNotVerified;

  /// No description provided for @responseWithinHour.
  ///
  /// In ar, this message translates to:
  /// **'خلال ساعة'**
  String get responseWithinHour;

  /// No description provided for @responseWithinHours.
  ///
  /// In ar, this message translates to:
  /// **'خلال {hours} ساعات'**
  String responseWithinHours(int hours);

  /// No description provided for @responseWithinDay.
  ///
  /// In ar, this message translates to:
  /// **'خلال يوم'**
  String get responseWithinDay;

  /// No description provided for @responseWithinDays.
  ///
  /// In ar, this message translates to:
  /// **'خلال أيام'**
  String get responseWithinDays;

  /// No description provided for @aboutSeller.
  ///
  /// In ar, this message translates to:
  /// **'نبذة عن البائع'**
  String get aboutSeller;

  /// No description provided for @sellerTabListings.
  ///
  /// In ar, this message translates to:
  /// **'الإعلانات ({count})'**
  String sellerTabListings(int count);

  /// No description provided for @sellerTabSold.
  ///
  /// In ar, this message translates to:
  /// **'تم البيع ({count})'**
  String sellerTabSold(int count);

  /// No description provided for @sellerTabReviews.
  ///
  /// In ar, this message translates to:
  /// **'التقييمات'**
  String get sellerTabReviews;

  /// No description provided for @kindCount.
  ///
  /// In ar, this message translates to:
  /// **'{label} ({count})'**
  String kindCount(String label, int count);

  /// No description provided for @sellerKindAll.
  ///
  /// In ar, this message translates to:
  /// **'الكل'**
  String get sellerKindAll;

  /// No description provided for @sellerKindSale.
  ///
  /// In ar, this message translates to:
  /// **'بيع وتقبيل'**
  String get sellerKindSale;

  /// No description provided for @sellerKindAuction.
  ///
  /// In ar, this message translates to:
  /// **'سوم'**
  String get sellerKindAuction;

  /// No description provided for @sellerKindPrivate.
  ///
  /// In ar, this message translates to:
  /// **'خاص'**
  String get sellerKindPrivate;

  /// No description provided for @sellerKindRent.
  ///
  /// In ar, this message translates to:
  /// **'إيجار'**
  String get sellerKindRent;

  /// No description provided for @viewAllListings.
  ///
  /// In ar, this message translates to:
  /// **'عرض كل الإعلانات ({count})'**
  String viewAllListings(int count);

  /// No description provided for @rateSellerCta.
  ///
  /// In ar, this message translates to:
  /// **'قيّم تعاملك مع البائع'**
  String get rateSellerCta;

  /// No description provided for @reportSeller.
  ///
  /// In ar, this message translates to:
  /// **'الإبلاغ عن البائع'**
  String get reportSeller;

  /// No description provided for @reportSellerHint.
  ///
  /// In ar, this message translates to:
  /// **'في مشكلة أو تصرف مخالف؟ بلّغنا'**
  String get reportSellerHint;

  /// No description provided for @sellerNoListings.
  ///
  /// In ar, this message translates to:
  /// **'ما في إعلانات هون لسا'**
  String get sellerNoListings;

  /// No description provided for @sellerNoReviews.
  ///
  /// In ar, this message translates to:
  /// **'ما في تقييمات لسا، كون أول واحد بيقيّم'**
  String get sellerNoReviews;

  /// No description provided for @sortLabel.
  ///
  /// In ar, this message translates to:
  /// **'ترتيب: {sort} ▾'**
  String sortLabel(String sort);

  /// No description provided for @listingsCount.
  ///
  /// In ar, this message translates to:
  /// **'{count} إعلان'**
  String listingsCount(int count);

  /// No description provided for @activeListingsCount.
  ///
  /// In ar, this message translates to:
  /// **'{count} إعلان نشط'**
  String activeListingsCount(int count);

  /// No description provided for @loadingMore.
  ///
  /// In ar, this message translates to:
  /// **'بيتحمّل المزيد…'**
  String get loadingMore;

  /// No description provided for @follow.
  ///
  /// In ar, this message translates to:
  /// **'متابعة'**
  String get follow;

  /// No description provided for @unfollow.
  ///
  /// In ar, this message translates to:
  /// **'إلغاء المتابعة'**
  String get unfollow;

  /// No description provided for @followingNow.
  ///
  /// In ar, this message translates to:
  /// **'صرت تتابع {name}'**
  String followingNow(String name);

  /// No description provided for @followingNowBody.
  ///
  /// In ar, this message translates to:
  /// **'بيوصلك إشعار لما ينزّل مشروع جديد'**
  String get followingNowBody;

  /// No description provided for @unfollowedSeller.
  ///
  /// In ar, this message translates to:
  /// **'ألغيت متابعة {name}'**
  String unfollowedSeller(String name);

  /// No description provided for @undo.
  ///
  /// In ar, this message translates to:
  /// **'إلغاء'**
  String get undo;

  /// No description provided for @rateSellerTitle.
  ///
  /// In ar, this message translates to:
  /// **'قيّم البائع'**
  String get rateSellerTitle;

  /// No description provided for @aboutDeal.
  ///
  /// In ar, this message translates to:
  /// **'عن صفقة: {title} · #{number}'**
  String aboutDeal(String title, String number);

  /// No description provided for @howWasDealing.
  ///
  /// In ar, this message translates to:
  /// **'كيف كان تعاملك؟'**
  String get howWasDealing;

  /// No description provided for @ratingLabel.
  ///
  /// In ar, this message translates to:
  /// **'{label} · {stars} من 5'**
  String ratingLabel(String label, int stars);

  /// No description provided for @ratingWord1.
  ///
  /// In ar, this message translates to:
  /// **'سيء'**
  String get ratingWord1;

  /// No description provided for @ratingWord2.
  ///
  /// In ar, this message translates to:
  /// **'مقبول'**
  String get ratingWord2;

  /// No description provided for @ratingWord3.
  ///
  /// In ar, this message translates to:
  /// **'جيد'**
  String get ratingWord3;

  /// No description provided for @ratingWord4.
  ///
  /// In ar, this message translates to:
  /// **'جيد جداً'**
  String get ratingWord4;

  /// No description provided for @ratingWord5.
  ///
  /// In ar, this message translates to:
  /// **'ممتاز'**
  String get ratingWord5;

  /// No description provided for @pickStars.
  ///
  /// In ar, this message translates to:
  /// **'اختر عدد النجوم'**
  String get pickStars;

  /// No description provided for @whatDidYouLike.
  ///
  /// In ar, this message translates to:
  /// **'شو عجبك؟'**
  String get whatDidYouLike;

  /// No description provided for @tagPoliteDealing.
  ///
  /// In ar, this message translates to:
  /// **'تعامل راقي'**
  String get tagPoliteDealing;

  /// No description provided for @tagFastReply.
  ///
  /// In ar, this message translates to:
  /// **'رد سريع'**
  String get tagFastReply;

  /// No description provided for @tagAccurateInfo.
  ///
  /// In ar, this message translates to:
  /// **'معلومات دقيقة'**
  String get tagAccurateInfo;

  /// No description provided for @tagPunctual.
  ///
  /// In ar, this message translates to:
  /// **'التزام بالمواعيد'**
  String get tagPunctual;

  /// No description provided for @tagCompletePapers.
  ///
  /// In ar, this message translates to:
  /// **'أوراق مكتملة'**
  String get tagCompletePapers;

  /// No description provided for @tagOther.
  ///
  /// In ar, this message translates to:
  /// **'أخرى'**
  String get tagOther;

  /// No description provided for @writeComment.
  ///
  /// In ar, this message translates to:
  /// **'اكتب تعليقك'**
  String get writeComment;

  /// No description provided for @commentHint.
  ///
  /// In ar, this message translates to:
  /// **'احكِ عن تجربتك مع البائع…'**
  String get commentHint;

  /// No description provided for @sendRating.
  ///
  /// In ar, this message translates to:
  /// **'إرسال التقييم'**
  String get sendRating;

  /// No description provided for @ratingPublicNote.
  ///
  /// In ar, this message translates to:
  /// **'تقييمك بيظهر باسمك على بروفايل البائع'**
  String get ratingPublicNote;

  /// No description provided for @ratingThanksTitle.
  ///
  /// In ar, this message translates to:
  /// **'شكراً على تقييمك!'**
  String get ratingThanksTitle;

  /// No description provided for @ratingThanksBody.
  ///
  /// In ar, this message translates to:
  /// **'تقييمك بيساعد باقي المستخدمين يتعاملوا بثقة على إتمام.'**
  String get ratingThanksBody;

  /// No description provided for @backToProfile.
  ///
  /// In ar, this message translates to:
  /// **'رجوع للبروفايل'**
  String get backToProfile;

  /// No description provided for @charsCount.
  ///
  /// In ar, this message translates to:
  /// **'{count} / {max}'**
  String charsCount(int count, int max);

  /// No description provided for @shareSellerTitle.
  ///
  /// In ar, this message translates to:
  /// **'مشاركة بروفايل البائع'**
  String get shareSellerTitle;

  /// No description provided for @shareTelegram.
  ///
  /// In ar, this message translates to:
  /// **'تيليجرام'**
  String get shareTelegram;

  /// No description provided for @shareX.
  ///
  /// In ar, this message translates to:
  /// **'X'**
  String get shareX;

  /// No description provided for @shareSnapchat.
  ///
  /// In ar, this message translates to:
  /// **'سناب شات'**
  String get shareSnapchat;

  /// No description provided for @shareWhatsApp.
  ///
  /// In ar, this message translates to:
  /// **'واتساب'**
  String get shareWhatsApp;

  /// No description provided for @shareMore.
  ///
  /// In ar, this message translates to:
  /// **'المزيد'**
  String get shareMore;

  /// No description provided for @shareEmail.
  ///
  /// In ar, this message translates to:
  /// **'إيميل'**
  String get shareEmail;

  /// No description provided for @shareInstagram.
  ///
  /// In ar, this message translates to:
  /// **'انستقرام'**
  String get shareInstagram;

  /// No description provided for @shareMessages.
  ///
  /// In ar, this message translates to:
  /// **'رسائل'**
  String get shareMessages;

  /// No description provided for @copyLink.
  ///
  /// In ar, this message translates to:
  /// **'نسخ الرابط'**
  String get copyLink;

  /// No description provided for @profileLinkCopied.
  ///
  /// In ar, this message translates to:
  /// **'تم نسخ رابط البروفايل'**
  String get profileLinkCopied;

  /// No description provided for @profileQrTitle.
  ///
  /// In ar, this message translates to:
  /// **'رمز QR للبروفايل'**
  String get profileQrTitle;

  /// No description provided for @profileQrHint.
  ///
  /// In ar, this message translates to:
  /// **'خليه يمسحه بالكاميرا ويفتح البروفايل مباشرة'**
  String get profileQrHint;

  /// No description provided for @shareSellerMessage.
  ///
  /// In ar, this message translates to:
  /// **'شوف بروفايل {name} على إتمام: {link}'**
  String shareSellerMessage(String name, String link);

  /// No description provided for @shareAppUnavailable.
  ///
  /// In ar, this message translates to:
  /// **'التطبيق مش موجود على جهازك، نسخنا الرابط بداله'**
  String get shareAppUnavailable;

  /// No description provided for @reportChooseReason.
  ///
  /// In ar, this message translates to:
  /// **'اختر سبب الإبلاغ عن «{name}»'**
  String reportChooseReason(String name);

  /// No description provided for @reasonWrongInfo.
  ///
  /// In ar, this message translates to:
  /// **'معلومات الإعلان غير صحيحة'**
  String get reasonWrongInfo;

  /// No description provided for @reasonPrepayment.
  ///
  /// In ar, this message translates to:
  /// **'طلب تحويل مبلغ قبل المعاينة'**
  String get reasonPrepayment;

  /// No description provided for @reasonFraud.
  ///
  /// In ar, this message translates to:
  /// **'احتيال أو انتحال شخصية'**
  String get reasonFraud;

  /// No description provided for @reasonRude.
  ///
  /// In ar, this message translates to:
  /// **'أسلوب تعامل غير لائق'**
  String get reasonRude;

  /// No description provided for @reasonSpam.
  ///
  /// In ar, this message translates to:
  /// **'إعلان مكرر أو مزعج'**
  String get reasonSpam;

  /// No description provided for @reasonOther.
  ///
  /// In ar, this message translates to:
  /// **'سبب آخر'**
  String get reasonOther;

  /// No description provided for @reportDetailsLabel.
  ///
  /// In ar, this message translates to:
  /// **'اكتب تفاصيل أكثر (اختياري)'**
  String get reportDetailsLabel;

  /// No description provided for @reportDetailsHint.
  ///
  /// In ar, this message translates to:
  /// **'احكِ شو صار معك…'**
  String get reportDetailsHint;

  /// No description provided for @reportPrivacyNote.
  ///
  /// In ar, this message translates to:
  /// **'بلاغك سري، وما بنبلّغ البائع مين اللي أرسله'**
  String get reportPrivacyNote;

  /// No description provided for @reportSentTitle.
  ///
  /// In ar, this message translates to:
  /// **'وصل بلاغك للإدارة'**
  String get reportSentTitle;

  /// No description provided for @reportSentBody.
  ///
  /// In ar, this message translates to:
  /// **'شكراً إنك بتساعدنا نخلي إتمام آمن للجميع. فريقنا رح يراجع البلاغ خلال 24 ساعة، وبنبلّغك بالنتيجة.'**
  String get reportSentBody;

  /// No description provided for @reportNumber.
  ///
  /// In ar, this message translates to:
  /// **'رقم البلاغ'**
  String get reportNumber;

  /// No description provided for @trackMyReports.
  ///
  /// In ar, this message translates to:
  /// **'تابع بلاغك من «بلاغاتي»'**
  String get trackMyReports;

  /// No description provided for @callSellerTitle.
  ///
  /// In ar, this message translates to:
  /// **'الاتصال بالبائع'**
  String get callSellerTitle;

  /// No description provided for @usuallyReplies.
  ///
  /// In ar, this message translates to:
  /// **'بيرد عادةً {time}'**
  String usuallyReplies(String time);

  /// No description provided for @copyNumber.
  ///
  /// In ar, this message translates to:
  /// **'نسخ الرقم'**
  String get copyNumber;

  /// No description provided for @callNow.
  ///
  /// In ar, this message translates to:
  /// **'اتصل الآن'**
  String get callNow;

  /// No description provided for @noPrepaymentWarning.
  ///
  /// In ar, this message translates to:
  /// **'لا تحوّل أي مبلغ قبل معاينة المشروع والتأكد من الأوراق'**
  String get noPrepaymentWarning;

  /// No description provided for @numberCopied.
  ///
  /// In ar, this message translates to:
  /// **'تم نسخ الرقم'**
  String get numberCopied;

  /// No description provided for @newMessagesCount.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =0{ما في رسائل جديدة} =1{عندك رسالة جديدة} =2{عندك رسالتين جديدتين} few{عندك {count} رسائل جديدة} other{عندك {count} رسالة جديدة}}'**
  String newMessagesCount(int count);

  /// No description provided for @chatSearchHint.
  ///
  /// In ar, this message translates to:
  /// **'ابحث بالاسم أو رقم الإعلان…'**
  String get chatSearchHint;

  /// No description provided for @onlineNow.
  ///
  /// In ar, this message translates to:
  /// **'متصلين الآن'**
  String get onlineNow;

  /// No description provided for @chatsAll.
  ///
  /// In ar, this message translates to:
  /// **'الكل'**
  String get chatsAll;

  /// No description provided for @chatsUnread.
  ///
  /// In ar, this message translates to:
  /// **'غير مقروءة'**
  String get chatsUnread;

  /// No description provided for @chatsArchived.
  ///
  /// In ar, this message translates to:
  /// **'المؤرشفة'**
  String get chatsArchived;

  /// No description provided for @typingNow.
  ///
  /// In ar, this message translates to:
  /// **'يكتب الآن'**
  String get typingNow;

  /// No description provided for @youPrefix.
  ///
  /// In ar, this message translates to:
  /// **'أنت: {text}'**
  String youPrefix(String text);

  /// No description provided for @voiceMessage.
  ///
  /// In ar, this message translates to:
  /// **'رسالة صوتية'**
  String get voiceMessage;

  /// No description provided for @photoMessage.
  ///
  /// In ar, this message translates to:
  /// **'📷 صورة'**
  String get photoMessage;

  /// No description provided for @yesterday.
  ///
  /// In ar, this message translates to:
  /// **'أمس'**
  String get yesterday;

  /// No description provided for @today.
  ///
  /// In ar, this message translates to:
  /// **'اليوم'**
  String get today;

  /// No description provided for @noChats.
  ///
  /// In ar, this message translates to:
  /// **'ما في محادثات لسا'**
  String get noChats;

  /// No description provided for @noChatsBody.
  ///
  /// In ar, this message translates to:
  /// **'ابدأ محادثة من أي إعلان أو من بروفايل البائع'**
  String get noChatsBody;

  /// No description provided for @noUnreadChats.
  ///
  /// In ar, this message translates to:
  /// **'كل رسائلك مقروءة 👌'**
  String get noUnreadChats;

  /// No description provided for @noArchivedChats.
  ///
  /// In ar, this message translates to:
  /// **'ما في محادثات مؤرشفة'**
  String get noArchivedChats;

  /// No description provided for @noChatResults.
  ///
  /// In ar, this message translates to:
  /// **'ما لقينا محادثات بهالبحث'**
  String get noChatResults;

  /// No description provided for @startChatHint.
  ///
  /// In ar, this message translates to:
  /// **'ابدأ محادثة جديدة من صفحة أي إعلان أو بروفايل بائع'**
  String get startChatHint;

  /// No description provided for @lastSeenToday.
  ///
  /// In ar, this message translates to:
  /// **'آخر ظهور اليوم {time}'**
  String lastSeenToday(String time);

  /// No description provided for @lastSeenOn.
  ///
  /// In ar, this message translates to:
  /// **'آخر ظهور {date}'**
  String lastSeenOn(String date);

  /// No description provided for @onlineStatus.
  ///
  /// In ar, this message translates to:
  /// **'متصل الآن'**
  String get onlineStatus;

  /// No description provided for @chatStartedAboutListing.
  ///
  /// In ar, this message translates to:
  /// **'بدأت محادثة جديدة عن إعلان · اليوم'**
  String get chatStartedAboutListing;

  /// No description provided for @viewListingArrow.
  ///
  /// In ar, this message translates to:
  /// **'عرض الإعلان ←'**
  String get viewListingArrow;

  /// No description provided for @viewListingAction.
  ///
  /// In ar, this message translates to:
  /// **'عرض الإعلان'**
  String get viewListingAction;

  /// No description provided for @autoWelcomeAt.
  ///
  /// In ar, this message translates to:
  /// **'رسالة ترحيب تلقائية · {time}'**
  String autoWelcomeAt(String time);

  /// No description provided for @messageHint.
  ///
  /// In ar, this message translates to:
  /// **'اكتب رسالتك…'**
  String get messageHint;

  /// No description provided for @chatEmptyTitle.
  ///
  /// In ar, this message translates to:
  /// **'بداية محادثتك مع {name}'**
  String chatEmptyTitle(String name);

  /// No description provided for @chatEmptyBody.
  ///
  /// In ar, this message translates to:
  /// **'هاي أول محادثة بينكم. اسأله عن أي إعلان من إعلاناته، أو اتفقوا على موعد معاينة.'**
  String get chatEmptyBody;

  /// No description provided for @chatTrust.
  ///
  /// In ar, this message translates to:
  /// **'معلن موثّق · {rating} ★ · {deals} صفقات'**
  String chatTrust(String rating, String deals);

  /// No description provided for @chatSafety.
  ///
  /// In ar, this message translates to:
  /// **'🔒 لا تحوّل أي مبلغ قبل المعاينة والتأكد من الأوراق'**
  String get chatSafety;

  /// No description provided for @quickListingAvailable.
  ///
  /// In ar, this message translates to:
  /// **'الإعلان لسا متاح؟'**
  String get quickListingAvailable;

  /// No description provided for @quickViewing.
  ///
  /// In ar, this message translates to:
  /// **'📅 بدي موعد معاينة'**
  String get quickViewing;

  /// No description provided for @quickMoreDetails.
  ///
  /// In ar, this message translates to:
  /// **'💬 ممكن تفاصيل أكثر؟'**
  String get quickMoreDetails;

  /// No description provided for @quickLocation.
  ///
  /// In ar, this message translates to:
  /// **'📍 ممكن ترسلي الموقع؟'**
  String get quickLocation;

  /// No description provided for @quickYourListings.
  ///
  /// In ar, this message translates to:
  /// **'📋 إعلاناتك المتاحة؟'**
  String get quickYourListings;

  /// No description provided for @quickSalam.
  ///
  /// In ar, this message translates to:
  /// **'السلام عليكم 👋'**
  String get quickSalam;

  /// No description provided for @voiceComingSoon.
  ///
  /// In ar, this message translates to:
  /// **'الرسائل الصوتية قريباً'**
  String get voiceComingSoon;

  /// No description provided for @messageFailed.
  ///
  /// In ar, this message translates to:
  /// **'ما انبعتت · اضغط لتعيد الإرسال'**
  String get messageFailed;

  /// No description provided for @menuViewProfile.
  ///
  /// In ar, this message translates to:
  /// **'عرض بروفايل البائع'**
  String get menuViewProfile;

  /// No description provided for @menuSearch.
  ///
  /// In ar, this message translates to:
  /// **'البحث في المحادثة'**
  String get menuSearch;

  /// No description provided for @menuMedia.
  ///
  /// In ar, this message translates to:
  /// **'الصور والروابط المرسلة'**
  String get menuMedia;

  /// No description provided for @menuMute.
  ///
  /// In ar, this message translates to:
  /// **'كتم الإشعارات'**
  String get menuMute;

  /// No description provided for @menuPin.
  ///
  /// In ar, this message translates to:
  /// **'تثبيت المحادثة'**
  String get menuPin;

  /// No description provided for @menuUnpin.
  ///
  /// In ar, this message translates to:
  /// **'إلغاء التثبيت'**
  String get menuUnpin;

  /// No description provided for @menuArchive.
  ///
  /// In ar, this message translates to:
  /// **'أرشفة المحادثة'**
  String get menuArchive;

  /// No description provided for @menuDelete.
  ///
  /// In ar, this message translates to:
  /// **'حذف المحادثة'**
  String get menuDelete;

  /// No description provided for @menuBlock.
  ///
  /// In ar, this message translates to:
  /// **'حظر المستخدم'**
  String get menuBlock;

  /// No description provided for @menuReport.
  ///
  /// In ar, this message translates to:
  /// **'الإبلاغ عن المستخدم'**
  String get menuReport;

  /// No description provided for @cancel.
  ///
  /// In ar, this message translates to:
  /// **'إلغاء'**
  String get cancel;

  /// No description provided for @searchResultOf.
  ///
  /// In ar, this message translates to:
  /// **'نتيجة {index} من {total}'**
  String searchResultOf(int index, int total);

  /// No description provided for @noSearchResults.
  ///
  /// In ar, this message translates to:
  /// **'ما في نتائج'**
  String get noSearchResults;

  /// No description provided for @mediaTitle.
  ///
  /// In ar, this message translates to:
  /// **'الصور والروابط'**
  String get mediaTitle;

  /// No description provided for @withUser.
  ///
  /// In ar, this message translates to:
  /// **'مع {name}'**
  String withUser(String name);

  /// No description provided for @mediaPhotosTab.
  ///
  /// In ar, this message translates to:
  /// **'صور وفيديوهات ({count})'**
  String mediaPhotosTab(int count);

  /// No description provided for @mediaLinksTab.
  ///
  /// In ar, this message translates to:
  /// **'روابط ({count})'**
  String mediaLinksTab(int count);

  /// No description provided for @thisWeek.
  ///
  /// In ar, this message translates to:
  /// **'هذا الأسبوع'**
  String get thisWeek;

  /// No description provided for @earlier.
  ///
  /// In ar, this message translates to:
  /// **'أقدم'**
  String get earlier;

  /// No description provided for @noMedia.
  ///
  /// In ar, this message translates to:
  /// **'ما في صور أو روابط لسا'**
  String get noMedia;

  /// No description provided for @muteTitle.
  ///
  /// In ar, this message translates to:
  /// **'كتم إشعارات {name}'**
  String muteTitle(String name);

  /// No description provided for @muteSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'ما رح توصلك إشعارات رسائله خلال هالمدة'**
  String get muteSubtitle;

  /// No description provided for @muteHour.
  ///
  /// In ar, this message translates to:
  /// **'ساعة واحدة'**
  String get muteHour;

  /// No description provided for @muteEightHours.
  ///
  /// In ar, this message translates to:
  /// **'8 ساعات'**
  String get muteEightHours;

  /// No description provided for @muteWeek.
  ///
  /// In ar, this message translates to:
  /// **'أسبوع'**
  String get muteWeek;

  /// No description provided for @muteAlways.
  ///
  /// In ar, this message translates to:
  /// **'دائماً'**
  String get muteAlways;

  /// No description provided for @muteAction.
  ///
  /// In ar, this message translates to:
  /// **'كتم الإشعارات'**
  String get muteAction;

  /// No description provided for @unmute.
  ///
  /// In ar, this message translates to:
  /// **'إلغاء الكتم'**
  String get unmute;

  /// No description provided for @deleteChatTitle.
  ///
  /// In ar, this message translates to:
  /// **'حذف المحادثة؟'**
  String get deleteChatTitle;

  /// No description provided for @deleteChatBody.
  ///
  /// In ar, this message translates to:
  /// **'رح تنحذف كل الرسائل والصور من عندك بس، وما بتقدر ترجعها. {name} رح تضل المحادثة عنده.'**
  String deleteChatBody(String name);

  /// No description provided for @blockUserTitle.
  ///
  /// In ar, this message translates to:
  /// **'حظر {name}؟'**
  String blockUserTitle(String name);

  /// No description provided for @blockUserBody.
  ///
  /// In ar, this message translates to:
  /// **'ما رح يقدر يراسلك أو يتصل فيك، وما رح تشوف إعلاناته. بتقدر تلغي الحظر من الإعدادات بأي وقت.'**
  String get blockUserBody;

  /// No description provided for @chatPinned.
  ///
  /// In ar, this message translates to:
  /// **'تم تثبيت المحادثة'**
  String get chatPinned;

  /// No description provided for @chatPinnedBody.
  ///
  /// In ar, this message translates to:
  /// **'بتضل فوق بقائمة الرسائل'**
  String get chatPinnedBody;

  /// No description provided for @chatUnpinned.
  ///
  /// In ar, this message translates to:
  /// **'ألغيت تثبيت المحادثة'**
  String get chatUnpinned;

  /// No description provided for @chatArchived.
  ///
  /// In ar, this message translates to:
  /// **'تمت أرشفة المحادثة'**
  String get chatArchived;

  /// No description provided for @chatArchivedBody.
  ///
  /// In ar, this message translates to:
  /// **'بتلاقيها بتاب «المؤرشفة»'**
  String get chatArchivedBody;

  /// No description provided for @chatMuted.
  ///
  /// In ar, this message translates to:
  /// **'تم كتم إشعارات المحادثة'**
  String get chatMuted;

  /// No description provided for @chatMutedBody.
  ///
  /// In ar, this message translates to:
  /// **'ما رح توصلك إشعارات رسائله'**
  String get chatMutedBody;

  /// No description provided for @chatUnmuted.
  ///
  /// In ar, this message translates to:
  /// **'رجعت إشعارات المحادثة'**
  String get chatUnmuted;

  /// No description provided for @chatDeleted.
  ///
  /// In ar, this message translates to:
  /// **'تم حذف المحادثة'**
  String get chatDeleted;

  /// No description provided for @userBlocked.
  ///
  /// In ar, this message translates to:
  /// **'تم حظر {name}'**
  String userBlocked(String name);

  /// No description provided for @userBlockedBody.
  ///
  /// In ar, this message translates to:
  /// **'بتقدر تلغي الحظر من الإعدادات بأي وقت'**
  String get userBlockedBody;

  /// No description provided for @callUser.
  ///
  /// In ar, this message translates to:
  /// **'اتصال'**
  String get callUser;

  /// No description provided for @sendMessage.
  ///
  /// In ar, this message translates to:
  /// **'إرسال'**
  String get sendMessage;

  /// No description provided for @attachPhoto.
  ///
  /// In ar, this message translates to:
  /// **'إرفاق صورة'**
  String get attachPhoto;

  /// No description provided for @chatPhotoFailed.
  ///
  /// In ar, this message translates to:
  /// **'ما قدرنا نفتح الصورة'**
  String get chatPhotoFailed;

  /// No description provided for @linkUnavailable.
  ///
  /// In ar, this message translates to:
  /// **'ما قدرنا نفتح الرابط'**
  String get linkUnavailable;

  /// No description provided for @newNotificationsCount.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =0{ما في إشعارات جديدة} =1{عندك إشعار جديد} =2{عندك إشعارين جداد} few{عندك {count} إشعارات جديدة} other{عندك {count} إشعار جديد}}'**
  String newNotificationsCount(int count);

  /// No description provided for @markAllRead.
  ///
  /// In ar, this message translates to:
  /// **'تحديد الكل كمقروء'**
  String get markAllRead;

  /// No description provided for @notifTabAll.
  ///
  /// In ar, this message translates to:
  /// **'الكل'**
  String get notifTabAll;

  /// No description provided for @notifTabAuction.
  ///
  /// In ar, this message translates to:
  /// **'السوم'**
  String get notifTabAuction;

  /// No description provided for @notifTabMessages.
  ///
  /// In ar, this message translates to:
  /// **'الرسائل'**
  String get notifTabMessages;

  /// No description provided for @notifTabFollowing.
  ///
  /// In ar, this message translates to:
  /// **'المتابَعين'**
  String get notifTabFollowing;

  /// No description provided for @notifTabAccount.
  ///
  /// In ar, this message translates to:
  /// **'الحساب'**
  String get notifTabAccount;

  /// No description provided for @notifRaiseBid.
  ///
  /// In ar, this message translates to:
  /// **'زد سومك'**
  String get notifRaiseBid;

  /// No description provided for @notifViewAuction.
  ///
  /// In ar, this message translates to:
  /// **'شوف السوم'**
  String get notifViewAuction;

  /// No description provided for @notifContactSeller.
  ///
  /// In ar, this message translates to:
  /// **'تواصل مع البائع'**
  String get notifContactSeller;

  /// No description provided for @noNotifications.
  ///
  /// In ar, this message translates to:
  /// **'ما في إشعارات هون'**
  String get noNotifications;

  /// No description provided for @noNotificationsBody.
  ///
  /// In ar, this message translates to:
  /// **'أول ما يصير اشي جديد بتلاقيه هون'**
  String get noNotificationsBody;

  /// No description provided for @allMarkedRead.
  ///
  /// In ar, this message translates to:
  /// **'كل الإشعارات صارت مقروءة'**
  String get allMarkedRead;

  /// No description provided for @notificationSettings.
  ///
  /// In ar, this message translates to:
  /// **'إعدادات الإشعارات'**
  String get notificationSettings;

  /// No description provided for @timeNow.
  ///
  /// In ar, this message translates to:
  /// **'الآن'**
  String get timeNow;

  /// No description provided for @minutesShort.
  ///
  /// In ar, this message translates to:
  /// **'{count} د'**
  String minutesShort(int count);

  /// No description provided for @hoursShort.
  ///
  /// In ar, this message translates to:
  /// **'{count} س'**
  String hoursShort(int count);

  /// No description provided for @followingTitle.
  ///
  /// In ar, this message translates to:
  /// **'المتابَعين'**
  String get followingTitle;

  /// No description provided for @followingSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =0{لسا ما تابعت أي بائع} =1{بتتابع بائع واحد · بيوصلك إشعار لما ينزّل إعلان جديد} =2{بتتابع بائعين · بيوصلك إشعار لما ينزلوا إعلان جديد} few{بتتابع {count} بائعين · بيوصلك إشعار لما ينزلوا إعلان جديد} other{بتتابع {count} بائع · بيوصلك إشعار لما ينزلوا إعلان جديد}}'**
  String followingSubtitle(int count);

  /// No description provided for @searchSellersHint.
  ///
  /// In ar, this message translates to:
  /// **'ابحث عن بائع…'**
  String get searchSellersHint;

  /// No description provided for @sortHasNew.
  ///
  /// In ar, this message translates to:
  /// **'فيه جديد'**
  String get sortHasNew;

  /// No description provided for @sortTopRated.
  ///
  /// In ar, this message translates to:
  /// **'الأعلى تقييماً'**
  String get sortTopRated;

  /// No description provided for @followedButton.
  ///
  /// In ar, this message translates to:
  /// **'متابَع'**
  String get followedButton;

  /// No description provided for @sellerListingsCount.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, few{{count} إعلانات} other{{count} إعلان}}'**
  String sellerListingsCount(int count);

  /// No description provided for @newListingsBadge.
  ///
  /// In ar, this message translates to:
  /// **'{count} إعلان جديد'**
  String newListingsBadge(int count);

  /// No description provided for @unfollowTitle.
  ///
  /// In ar, this message translates to:
  /// **'إلغاء متابعة {name}؟'**
  String unfollowTitle(String name);

  /// No description provided for @unfollowBody.
  ///
  /// In ar, this message translates to:
  /// **'ما رح توصلك إشعارات إعلاناته الجديدة، وبتقدر ترجع تتابعه من بروفايله بأي وقت.'**
  String get unfollowBody;

  /// No description provided for @muteInsteadOfUnfollow.
  ///
  /// In ar, this message translates to:
  /// **'بدل الإلغاء: وقّف الإشعارات بس'**
  String get muteInsteadOfUnfollow;

  /// No description provided for @keepFollowing.
  ///
  /// In ar, this message translates to:
  /// **'خليني متابع'**
  String get keepFollowing;

  /// No description provided for @unfollowedToastBody.
  ///
  /// In ar, this message translates to:
  /// **'ما رح يوصلك إشعار من إعلاناته'**
  String get unfollowedToastBody;

  /// No description provided for @undoAction.
  ///
  /// In ar, this message translates to:
  /// **'تراجع'**
  String get undoAction;

  /// No description provided for @followNotificationsOff.
  ///
  /// In ar, this message translates to:
  /// **'وقّفنا إشعارات {name}'**
  String followNotificationsOff(String name);

  /// No description provided for @followNotificationsOn.
  ///
  /// In ar, this message translates to:
  /// **'رجعت إشعارات {name}'**
  String followNotificationsOn(String name);

  /// No description provided for @noFollowingTitle.
  ///
  /// In ar, this message translates to:
  /// **'لسا ما تابعت حدا'**
  String get noFollowingTitle;

  /// No description provided for @noFollowingBody.
  ///
  /// In ar, this message translates to:
  /// **'تابع البائعين اللي عاجبينك من بروفايلهم، وبيوصلك إشعار أول ما ينزلوا مشروع جديد.'**
  String get noFollowingBody;

  /// No description provided for @browseProjects.
  ///
  /// In ar, this message translates to:
  /// **'تصفّح المشاريع'**
  String get browseProjects;

  /// No description provided for @noFollowingResults.
  ///
  /// In ar, this message translates to:
  /// **'ما لقينا بائع بهالاسم'**
  String get noFollowingResults;

  /// No description provided for @dealsSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'كل سوماتك وإعلاناتك بمكان واحد'**
  String get dealsSubtitle;

  /// No description provided for @dealsSubtitleEmpty.
  ///
  /// In ar, this message translates to:
  /// **'لسا ما ضفت ولا إعلان'**
  String get dealsSubtitleEmpty;

  /// No description provided for @statMyAds.
  ///
  /// In ar, this message translates to:
  /// **'إعلاناتي'**
  String get statMyAds;

  /// No description provided for @statReceived.
  ///
  /// In ar, this message translates to:
  /// **'طلبات وصلتني'**
  String get statReceived;

  /// No description provided for @statMyBids.
  ///
  /// In ar, this message translates to:
  /// **'مساوماتي'**
  String get statMyBids;

  /// No description provided for @tabReceived.
  ///
  /// In ar, this message translates to:
  /// **'طلبات المساومة'**
  String get tabReceived;

  /// No description provided for @phaseLive.
  ///
  /// In ar, this message translates to:
  /// **'شغّالة ({count})'**
  String phaseLive(int count);

  /// No description provided for @phaseEnded.
  ///
  /// In ar, this message translates to:
  /// **'منتهية ({count})'**
  String phaseEnded(int count);

  /// No description provided for @bidOutbid.
  ///
  /// In ar, this message translates to:
  /// **'تم تجاوز سومك'**
  String get bidOutbid;

  /// No description provided for @bidLeading.
  ///
  /// In ar, this message translates to:
  /// **'أنت الأعلى'**
  String get bidLeading;

  /// No description provided for @bidWon.
  ///
  /// In ar, this message translates to:
  /// **'فزت بالسوم 🎉'**
  String get bidWon;

  /// No description provided for @bidLost.
  ///
  /// In ar, this message translates to:
  /// **'رسى على مزايد ثاني'**
  String get bidLost;

  /// No description provided for @timeLeftClock.
  ///
  /// In ar, this message translates to:
  /// **'باقي {time}'**
  String timeLeftClock(String time);

  /// No description provided for @timeLeftDays.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =1{باقي يوم} =2{باقي يومين} few{باقي {count} أيام} other{باقي {count} يوم}}'**
  String timeLeftDays(int count);

  /// No description provided for @timeLeftHours.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =1{باقي ساعة} =2{باقي ساعتين} few{باقي {count} ساعات} other{باقي {count} ساعة}}'**
  String timeLeftHours(int count);

  /// No description provided for @auctionEndedAt.
  ///
  /// In ar, this message translates to:
  /// **'انتهى السوم · {date}'**
  String auctionEndedAt(String date);

  /// No description provided for @endedOn.
  ///
  /// In ar, this message translates to:
  /// **'انتهى {date}'**
  String endedOn(String date);

  /// No description provided for @finalPrice.
  ///
  /// In ar, this message translates to:
  /// **'السعر النهائي'**
  String get finalPrice;

  /// No description provided for @contactSellerToComplete.
  ///
  /// In ar, this message translates to:
  /// **'تواصل مع البائع لإتمام الصفقة'**
  String get contactSellerToComplete;

  /// No description provided for @noLiveBids.
  ///
  /// In ar, this message translates to:
  /// **'ما عندك سوم شغّال'**
  String get noLiveBids;

  /// No description provided for @noEndedBids.
  ///
  /// In ar, this message translates to:
  /// **'ما عندك سوم منتهي'**
  String get noEndedBids;

  /// No description provided for @noBidsBody.
  ///
  /// In ar, this message translates to:
  /// **'سوم على أي مشروع من «السوم المباشر» وبيطلع هون'**
  String get noBidsBody;

  /// No description provided for @newBidChip.
  ///
  /// In ar, this message translates to:
  /// **'سوم جديد'**
  String get newBidChip;

  /// No description provided for @receivedBidsCount.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =1{سوم واحد} =2{سومتين} few{{count} سومات} other{{count} سومة}}'**
  String receivedBidsCount(int count);

  /// No description provided for @openingPriceLabel.
  ///
  /// In ar, this message translates to:
  /// **'سعر الافتتاح'**
  String get openingPriceLabel;

  /// No description provided for @viewBids.
  ///
  /// In ar, this message translates to:
  /// **'شوف السومات ({count})'**
  String viewBids(int count);

  /// No description provided for @acceptedBidLabel.
  ///
  /// In ar, this message translates to:
  /// **'السوم المقبول'**
  String get acceptedBidLabel;

  /// No description provided for @buyerLabel.
  ///
  /// In ar, this message translates to:
  /// **'المشتري'**
  String get buyerLabel;

  /// No description provided for @bidsLabel.
  ///
  /// In ar, this message translates to:
  /// **'السومات'**
  String get bidsLabel;

  /// No description provided for @contactTopBidder.
  ///
  /// In ar, this message translates to:
  /// **'تواصل مع أعلى مزايد'**
  String get contactTopBidder;

  /// No description provided for @endedNoSale.
  ///
  /// In ar, this message translates to:
  /// **'انتهى بدون بيع'**
  String get endedNoSale;

  /// No description provided for @noLiveAuctions.
  ///
  /// In ar, this message translates to:
  /// **'ما في سوم شغّال على إعلاناتك'**
  String get noLiveAuctions;

  /// No description provided for @noEndedAuctions.
  ///
  /// In ar, this message translates to:
  /// **'ما في سوم منتهي'**
  String get noEndedAuctions;

  /// No description provided for @noAuctionsBody.
  ///
  /// In ar, this message translates to:
  /// **'لما تعرض مشروعك بالسوم، السومات اللي بتوصلك بتطلع هون'**
  String get noAuctionsBody;

  /// No description provided for @yourAdChip.
  ///
  /// In ar, this message translates to:
  /// **'إعلانك'**
  String get yourAdChip;

  /// No description provided for @auctionLiveChip.
  ///
  /// In ar, this message translates to:
  /// **'السوم شغّال'**
  String get auctionLiveChip;

  /// No description provided for @receivedBidsTitle.
  ///
  /// In ar, this message translates to:
  /// **'السومات اللي وصلتك ({count})'**
  String receivedBidsTitle(int count);

  /// No description provided for @topBadge.
  ///
  /// In ar, this message translates to:
  /// **'الأعلى'**
  String get topBadge;

  /// No description provided for @acceptNote.
  ///
  /// In ar, this message translates to:
  /// **'لما تقبل سوم بينتهي السوم فوراً، وبيوصل إشعار للمزايد الفائز وبتكملوا الصفقة بالشات.'**
  String get acceptNote;

  /// No description provided for @acceptTopBid.
  ///
  /// In ar, this message translates to:
  /// **'قبول أعلى سوم · {amount}'**
  String acceptTopBid(String amount);

  /// No description provided for @endAuctionAction.
  ///
  /// In ar, this message translates to:
  /// **'إنهاء السوم'**
  String get endAuctionAction;

  /// No description provided for @extendAuctionAction.
  ///
  /// In ar, this message translates to:
  /// **'تمديد السوم'**
  String get extendAuctionAction;

  /// No description provided for @acceptBidTitle.
  ///
  /// In ar, this message translates to:
  /// **'تقبل سوم {name}؟'**
  String acceptBidTitle(String name);

  /// No description provided for @acceptBidCaption.
  ///
  /// In ar, this message translates to:
  /// **'أعلى سوم من بين {count} سومة'**
  String acceptBidCaption(int count);

  /// No description provided for @acceptBidBody.
  ///
  /// In ar, this message translates to:
  /// **'بعد القبول السوم بينتهي فوراً وما بتقدر تتراجع. وبيوصل إشعار لـ{name} عشان تكمّلوا الصفقة.'**
  String acceptBidBody(String name);

  /// No description provided for @confirmAccept.
  ///
  /// In ar, this message translates to:
  /// **'تأكيد القبول'**
  String get confirmAccept;

  /// No description provided for @acceptedTitle.
  ///
  /// In ar, this message translates to:
  /// **'مبروك! قبلت السوم 🎉'**
  String get acceptedTitle;

  /// No description provided for @acceptedBody.
  ///
  /// In ar, this message translates to:
  /// **'بعتنا إشعار لـ{name}، وهلأ بتقدروا تتفقوا على التفاصيل وتكمّلوا الصفقة.'**
  String acceptedBody(String name);

  /// No description provided for @buyerVerified.
  ///
  /// In ar, this message translates to:
  /// **'المشتري · موثّق'**
  String get buyerVerified;

  /// No description provided for @projectLabel.
  ///
  /// In ar, this message translates to:
  /// **'المشروع'**
  String get projectLabel;

  /// No description provided for @adNumberLabel.
  ///
  /// In ar, this message translates to:
  /// **'رقم الإعلان'**
  String get adNumberLabel;

  /// No description provided for @chatWithName.
  ///
  /// In ar, this message translates to:
  /// **'تواصل مع {name} بالشات'**
  String chatWithName(String name);

  /// No description provided for @backToRequests.
  ///
  /// In ar, this message translates to:
  /// **'رجوع لطلبات المساومة'**
  String get backToRequests;

  /// No description provided for @extendTitle.
  ///
  /// In ar, this message translates to:
  /// **'حدّد موعد انتهاء السوم الجديد'**
  String get extendTitle;

  /// No description provided for @currentEndLabel.
  ///
  /// In ar, this message translates to:
  /// **'الموعد الحالي:'**
  String get currentEndLabel;

  /// No description provided for @dateLabel.
  ///
  /// In ar, this message translates to:
  /// **'التاريخ'**
  String get dateLabel;

  /// No description provided for @timeLabel.
  ///
  /// In ar, this message translates to:
  /// **'الساعة'**
  String get timeLabel;

  /// No description provided for @amShort.
  ///
  /// In ar, this message translates to:
  /// **'ص'**
  String get amShort;

  /// No description provided for @pmShort.
  ///
  /// In ar, this message translates to:
  /// **'م'**
  String get pmShort;

  /// No description provided for @extendSummary.
  ///
  /// In ar, this message translates to:
  /// **'رح تزوّد مدة السوم {duration}'**
  String extendSummary(String duration);

  /// No description provided for @newEndAt.
  ///
  /// In ar, this message translates to:
  /// **'بينتهي السوم الجديد: {date}'**
  String newEndAt(String date);

  /// No description provided for @confirmNewEnd.
  ///
  /// In ar, this message translates to:
  /// **'تأكيد الموعد الجديد'**
  String get confirmNewEnd;

  /// No description provided for @extendMustBeLater.
  ///
  /// In ar, this message translates to:
  /// **'اختار موعد بعد الموعد الحالي'**
  String get extendMustBeLater;

  /// No description provided for @durationDays.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =1{يوم} =2{يومين} few{{count} أيام} other{{count} يوم}}'**
  String durationDays(int count);

  /// No description provided for @durationHours.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =1{ساعة} =2{ساعتين} few{{count} ساعات} other{{count} ساعة}}'**
  String durationHours(int count);

  /// No description provided for @durationMinutes.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =1{دقيقة} =2{دقيقتين} few{{count} دقائق} other{{count} دقيقة}}'**
  String durationMinutes(int count);

  /// No description provided for @auctionExtended.
  ///
  /// In ar, this message translates to:
  /// **'تم تمديد السوم'**
  String get auctionExtended;

  /// No description provided for @auctionExtendedBody.
  ///
  /// In ar, this message translates to:
  /// **'بينتهي {date}'**
  String auctionExtendedBody(String date);

  /// No description provided for @endAuctionTitle.
  ///
  /// In ar, this message translates to:
  /// **'متأكد بدك تنهي السوم؟'**
  String get endAuctionTitle;

  /// No description provided for @endAuctionBody.
  ///
  /// In ar, this message translates to:
  /// **'السوم رح يتسكّر بدون بيع، والـ{count} سومة اللي وصلتك رح تتلغى، وبيوصل إشعار لكل المزايدين.'**
  String endAuctionBody(int count);

  /// No description provided for @auctionEndedToast.
  ///
  /// In ar, this message translates to:
  /// **'تم إنهاء السوم'**
  String get auctionEndedToast;

  /// No description provided for @auctionEndedToastBody.
  ///
  /// In ar, this message translates to:
  /// **'وصل إشعار لكل المزايدين على {title}'**
  String auctionEndedToastBody(String title);

  /// No description provided for @myBidHistory.
  ///
  /// In ar, this message translates to:
  /// **'سجل سوماتي على المشروع'**
  String get myBidHistory;

  /// No description provided for @youAt.
  ///
  /// In ar, this message translates to:
  /// **'أنت · {time}'**
  String youAt(String time);

  /// No description provided for @nameAt.
  ///
  /// In ar, this message translates to:
  /// **'{name} · {time}'**
  String nameAt(String name, String time);

  /// No description provided for @viewFullProject.
  ///
  /// In ar, this message translates to:
  /// **'عرض تفاصيل المشروع كاملة'**
  String get viewFullProject;

  /// No description provided for @raiseBidMin.
  ///
  /// In ar, this message translates to:
  /// **'زد سومك · أقل مبلغ {amount}'**
  String raiseBidMin(String amount);

  /// No description provided for @yesterdayAt.
  ///
  /// In ar, this message translates to:
  /// **'أمس · {time}'**
  String yesterdayAt(String time);

  /// No description provided for @adsFilterAll.
  ///
  /// In ar, this message translates to:
  /// **'الكل ({count})'**
  String adsFilterAll(int count);

  /// No description provided for @adsFilterActive.
  ///
  /// In ar, this message translates to:
  /// **'نشط ({count})'**
  String adsFilterActive(int count);

  /// No description provided for @adsFilterPaused.
  ///
  /// In ar, this message translates to:
  /// **'موقف مؤقت ({count})'**
  String adsFilterPaused(int count);

  /// No description provided for @adsFilterReview.
  ///
  /// In ar, this message translates to:
  /// **'قيد المراجعة ({count})'**
  String adsFilterReview(int count);

  /// No description provided for @adsFilterClosed.
  ///
  /// In ar, this message translates to:
  /// **'مباع / تم التأجير ({count})'**
  String adsFilterClosed(int count);

  /// No description provided for @adStatusActive.
  ///
  /// In ar, this message translates to:
  /// **'نشط'**
  String get adStatusActive;

  /// No description provided for @adStatusPaused.
  ///
  /// In ar, this message translates to:
  /// **'موقف مؤقت'**
  String get adStatusPaused;

  /// No description provided for @adStatusReview.
  ///
  /// In ar, this message translates to:
  /// **'قيد المراجعة'**
  String get adStatusReview;

  /// No description provided for @adStatusSold.
  ///
  /// In ar, this message translates to:
  /// **'مباع ✓'**
  String get adStatusSold;

  /// No description provided for @adStatusRented.
  ///
  /// In ar, this message translates to:
  /// **'تم التأجير ✓'**
  String get adStatusRented;

  /// No description provided for @adTypeSale.
  ///
  /// In ar, this message translates to:
  /// **'بيع وتقبيل'**
  String get adTypeSale;

  /// No description provided for @adTypeRent.
  ///
  /// In ar, this message translates to:
  /// **'إيجار'**
  String get adTypeRent;

  /// No description provided for @adMeta.
  ///
  /// In ar, this message translates to:
  /// **'{category} · رقم {number}'**
  String adMeta(String category, String number);

  /// No description provided for @priceLabel.
  ///
  /// In ar, this message translates to:
  /// **'السعر'**
  String get priceLabel;

  /// No description provided for @rentLabel.
  ///
  /// In ar, this message translates to:
  /// **'الإيجار'**
  String get rentLabel;

  /// No description provided for @salePriceLabel.
  ///
  /// In ar, this message translates to:
  /// **'سعر البيع'**
  String get salePriceLabel;

  /// No description provided for @pricePerUnit.
  ///
  /// In ar, this message translates to:
  /// **'{price} / {unit}'**
  String pricePerUnit(String price, String unit);

  /// No description provided for @markSold.
  ///
  /// In ar, this message translates to:
  /// **'علّم كمباع'**
  String get markSold;

  /// No description provided for @markRented.
  ///
  /// In ar, this message translates to:
  /// **'علّم كمؤجّر'**
  String get markRented;

  /// No description provided for @detailsAction.
  ///
  /// In ar, this message translates to:
  /// **'تفاصيل'**
  String get detailsAction;

  /// No description provided for @pauseAd.
  ///
  /// In ar, this message translates to:
  /// **'إيقاف مؤقت'**
  String get pauseAd;

  /// No description provided for @reactivateAd.
  ///
  /// In ar, this message translates to:
  /// **'إعادة تفعيل الإعلان'**
  String get reactivateAd;

  /// No description provided for @deleteAction.
  ///
  /// In ar, this message translates to:
  /// **'حذف'**
  String get deleteAction;

  /// No description provided for @viewSaleDetails.
  ///
  /// In ar, this message translates to:
  /// **'عرض تفاصيل البيع'**
  String get viewSaleDetails;

  /// No description provided for @viewRentDetails.
  ///
  /// In ar, this message translates to:
  /// **'عرض تفاصيل التأجير'**
  String get viewRentDetails;

  /// No description provided for @pausedNote.
  ///
  /// In ar, this message translates to:
  /// **'الإعلان مخفي عن المشترين لحد ما ترجع تفعّله'**
  String get pausedNote;

  /// No description provided for @reviewNote.
  ///
  /// In ar, this message translates to:
  /// **'الإدارة بتراجع إعلانك وبينزل خلال 24 ساعة'**
  String get reviewNote;

  /// No description provided for @noAdsTitle.
  ///
  /// In ar, this message translates to:
  /// **'لسا ما ضفت ولا إعلان'**
  String get noAdsTitle;

  /// No description provided for @noAdsBody.
  ///
  /// In ar, this message translates to:
  /// **'عندك مشروع بدك تبيعه أو تأجره أو تعرضه بالسوم؟ ضيف إعلانك الأول وخلّي المشترين يشوفوه.'**
  String get noAdsBody;

  /// No description provided for @addFirstAd.
  ///
  /// In ar, this message translates to:
  /// **'أضف إعلانك الأول'**
  String get addFirstAd;

  /// No description provided for @noAdsInFilter.
  ///
  /// In ar, this message translates to:
  /// **'ما في إعلانات بهالحالة'**
  String get noAdsInFilter;

  /// No description provided for @adMarkedSold.
  ///
  /// In ar, this message translates to:
  /// **'علّمنا الإعلان كمباع 🎉'**
  String get adMarkedSold;

  /// No description provided for @adMarkedRented.
  ///
  /// In ar, this message translates to:
  /// **'علّمنا الإعلان كمؤجّر 🎉'**
  String get adMarkedRented;

  /// No description provided for @adClosedBody.
  ///
  /// In ar, this message translates to:
  /// **'اختفى من البحث، وبتلاقيه بـ«مباع / تم التأجير»'**
  String get adClosedBody;

  /// No description provided for @adPausedToast.
  ///
  /// In ar, this message translates to:
  /// **'وقّفنا الإعلان مؤقتاً'**
  String get adPausedToast;

  /// No description provided for @adReactivated.
  ///
  /// In ar, this message translates to:
  /// **'رجع إعلانك ظاهر للمشترين'**
  String get adReactivated;

  /// No description provided for @adDeleted.
  ///
  /// In ar, this message translates to:
  /// **'انحذف الإعلان'**
  String get adDeleted;

  /// No description provided for @adRepublished.
  ///
  /// In ar, this message translates to:
  /// **'انبعت إعلانك للمراجعة'**
  String get adRepublished;

  /// No description provided for @deleteAdTitle.
  ///
  /// In ar, this message translates to:
  /// **'متأكد بدك تحذف الإعلان؟'**
  String get deleteAdTitle;

  /// No description provided for @deleteAdBody.
  ///
  /// In ar, this message translates to:
  /// **'رح ينحذف الإعلان وكل المحادثات والإحصائيات تبعه، وما بتقدر ترجعه.'**
  String get deleteAdBody;

  /// No description provided for @deleteAdAction.
  ///
  /// In ar, this message translates to:
  /// **'حذف الإعلان'**
  String get deleteAdAction;

  /// No description provided for @markSoldTitle.
  ///
  /// In ar, this message translates to:
  /// **'علّم الإعلان كمباع؟'**
  String get markSoldTitle;

  /// No description provided for @markRentedTitle.
  ///
  /// In ar, this message translates to:
  /// **'علّم الإعلان كمؤجّر؟'**
  String get markRentedTitle;

  /// No description provided for @markClosedBody.
  ///
  /// In ar, this message translates to:
  /// **'الإعلان رح يختفي من البحث، وبتقدر ترجع تنشره بأي وقت.'**
  String get markClosedBody;

  /// No description provided for @yourAdBanner.
  ///
  /// In ar, this message translates to:
  /// **'هاد إعلانك · {type}'**
  String yourAdBanner(String type);

  /// No description provided for @adStatsLine.
  ///
  /// In ar, this message translates to:
  /// **'👁 {views} مشاهدة · 💬 {chats} محادثات · رقم {number}'**
  String adStatsLine(String views, String chats, String number);

  /// No description provided for @toggleSoldTitle.
  ///
  /// In ar, this message translates to:
  /// **'علّم الإعلان كمباع'**
  String get toggleSoldTitle;

  /// No description provided for @toggleSoldBody.
  ///
  /// In ar, this message translates to:
  /// **'لما تفعّله بيتحوّل الإعلان لـ«مباع» وبيختفي من البحث'**
  String get toggleSoldBody;

  /// No description provided for @toggleRentedTitle.
  ///
  /// In ar, this message translates to:
  /// **'علّم الإعلان كمؤجّر'**
  String get toggleRentedTitle;

  /// No description provided for @toggleRentedBody.
  ///
  /// In ar, this message translates to:
  /// **'لما تفعّله بيتحوّل الإعلان لـ«تم التأجير» وبيختفي من البحث'**
  String get toggleRentedBody;

  /// No description provided for @editAd.
  ///
  /// In ar, this message translates to:
  /// **'تعديل'**
  String get editAd;

  /// No description provided for @republishAd.
  ///
  /// In ar, this message translates to:
  /// **'أعد النشر'**
  String get republishAd;

  /// No description provided for @pausedBannerTitle.
  ///
  /// In ar, this message translates to:
  /// **'إعلانك موقف مؤقت ⏸'**
  String get pausedBannerTitle;

  /// No description provided for @pausedBannerBody.
  ///
  /// In ar, this message translates to:
  /// **'الإعلان مخفي عن المشترين ومحدش بيقدر يشوفه أو يراسلك عليه، لحد ما ترجع تفعّله.'**
  String get pausedBannerBody;

  /// No description provided for @visibleToggleTitle.
  ///
  /// In ar, this message translates to:
  /// **'الإعلان ظاهر للمشترين'**
  String get visibleToggleTitle;

  /// No description provided for @visibleToggleBody.
  ///
  /// In ar, this message translates to:
  /// **'فعّله عشان يرجع يطلع بالبحث'**
  String get visibleToggleBody;

  /// No description provided for @reviewBannerTitle.
  ///
  /// In ar, this message translates to:
  /// **'إعلانك قيد المراجعة'**
  String get reviewBannerTitle;

  /// No description provided for @reviewBannerBody.
  ///
  /// In ar, this message translates to:
  /// **'الإدارة بتراجع إعلانك وبينزل للمشترين خلال 24 ساعة. رح يوصلك إشعار أول ما ينقبل.'**
  String get reviewBannerBody;

  /// No description provided for @stepSubmitted.
  ///
  /// In ar, this message translates to:
  /// **'تم الإرسال'**
  String get stepSubmitted;

  /// No description provided for @stepReview.
  ///
  /// In ar, this message translates to:
  /// **'قيد المراجعة'**
  String get stepReview;

  /// No description provided for @stepPublished.
  ///
  /// In ar, this message translates to:
  /// **'نشر الإعلان'**
  String get stepPublished;

  /// No description provided for @soldBannerTitle.
  ///
  /// In ar, this message translates to:
  /// **'تم بيع إعلانك 🎉'**
  String get soldBannerTitle;

  /// No description provided for @rentedBannerTitle.
  ///
  /// In ar, this message translates to:
  /// **'تم تأجير إعلانك 🎉'**
  String get rentedBannerTitle;

  /// No description provided for @soldBannerBody.
  ///
  /// In ar, this message translates to:
  /// **'انباع يوم {date}، والإعلان مخفي هلأ عن نتائج البحث.'**
  String soldBannerBody(String date);

  /// No description provided for @rentedBannerBody.
  ///
  /// In ar, this message translates to:
  /// **'تأجّر يوم {date}، والإعلان مخفي هلأ عن نتائج البحث.'**
  String rentedBannerBody(String date);

  /// No description provided for @myAuctionBanner.
  ///
  /// In ar, this message translates to:
  /// **'هاد إعلانك · السوم شغّال'**
  String get myAuctionBanner;

  /// No description provided for @myAuctionStats.
  ///
  /// In ar, this message translates to:
  /// **'👁 {views} مشاهدة · 🔨 {bids} سومة · رقم {number}'**
  String myAuctionStats(String views, String bids, String number);

  /// No description provided for @statFavorites.
  ///
  /// In ar, this message translates to:
  /// **'المفضلة'**
  String get statFavorites;

  /// No description provided for @statMyAdsShort.
  ///
  /// In ar, this message translates to:
  /// **'إعلاناتي'**
  String get statMyAdsShort;

  /// No description provided for @statMyBidsShort.
  ///
  /// In ar, this message translates to:
  /// **'سوماتي'**
  String get statMyBidsShort;

  /// No description provided for @editProfile.
  ///
  /// In ar, this message translates to:
  /// **'تعديل البيانات'**
  String get editProfile;

  /// No description provided for @becomeSellerTitle.
  ///
  /// In ar, this message translates to:
  /// **'عندك مشروع للبيع؟'**
  String get becomeSellerTitle;

  /// No description provided for @becomeSellerBody.
  ///
  /// In ar, this message translates to:
  /// **'نزّل إعلانك وخلّي آلاف المشترين يشوفوه'**
  String get becomeSellerBody;

  /// No description provided for @addListingShort.
  ///
  /// In ar, this message translates to:
  /// **'أضف إعلان'**
  String get addListingShort;

  /// No description provided for @groupAccount.
  ///
  /// In ar, this message translates to:
  /// **'حسابي'**
  String get groupAccount;

  /// No description provided for @groupActivity.
  ///
  /// In ar, this message translates to:
  /// **'نشاطي'**
  String get groupActivity;

  /// No description provided for @groupPreferences.
  ///
  /// In ar, this message translates to:
  /// **'التفضيلات'**
  String get groupPreferences;

  /// No description provided for @groupSupport.
  ///
  /// In ar, this message translates to:
  /// **'الدعم'**
  String get groupSupport;

  /// No description provided for @personalInfo.
  ///
  /// In ar, this message translates to:
  /// **'البيانات الشخصية'**
  String get personalInfo;

  /// No description provided for @securitySettings.
  ///
  /// In ar, this message translates to:
  /// **'كلمة المرور والأمان'**
  String get securitySettings;

  /// No description provided for @accountVerification.
  ///
  /// In ar, this message translates to:
  /// **'توثيق الحساب'**
  String get accountVerification;

  /// No description provided for @notVerified.
  ///
  /// In ar, this message translates to:
  /// **'غير موثّق'**
  String get notVerified;

  /// No description provided for @verificationPending.
  ///
  /// In ar, this message translates to:
  /// **'قيد المراجعة'**
  String get verificationPending;

  /// No description provided for @followingRow.
  ///
  /// In ar, this message translates to:
  /// **'المتابَعين'**
  String get followingRow;

  /// No description provided for @settingsLanguage.
  ///
  /// In ar, this message translates to:
  /// **'اللغة'**
  String get settingsLanguage;

  /// No description provided for @countryAndCurrency.
  ///
  /// In ar, this message translates to:
  /// **'الدولة والعملة'**
  String get countryAndCurrency;

  /// No description provided for @appearanceSetting.
  ///
  /// In ar, this message translates to:
  /// **'المظهر'**
  String get appearanceSetting;

  /// No description provided for @helpCenter.
  ///
  /// In ar, this message translates to:
  /// **'مركز المساعدة'**
  String get helpCenter;

  /// No description provided for @contactUs.
  ///
  /// In ar, this message translates to:
  /// **'تواصل معنا'**
  String get contactUs;

  /// No description provided for @myReports.
  ///
  /// In ar, this message translates to:
  /// **'بلاغاتي'**
  String get myReports;

  /// No description provided for @logoutAction.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل الخروج'**
  String get logoutAction;

  /// No description provided for @deleteAccountAction.
  ///
  /// In ar, this message translates to:
  /// **'حذف الحساب'**
  String get deleteAccountAction;

  /// No description provided for @appVersion.
  ///
  /// In ar, this message translates to:
  /// **'إتمام · الإصدار {version}'**
  String appVersion(String version);

  /// No description provided for @shareAppMessage.
  ///
  /// In ar, this message translates to:
  /// **'جرّب إتمام: فرص البيع والتقبيل بالسعودية والكويت {link}'**
  String shareAppMessage(String link);

  /// No description provided for @bioLabel.
  ///
  /// In ar, this message translates to:
  /// **'نبذة عنك'**
  String get bioLabel;

  /// No description provided for @saveChanges.
  ///
  /// In ar, this message translates to:
  /// **'حفظ التغييرات'**
  String get saveChanges;

  /// No description provided for @changesSaved.
  ///
  /// In ar, this message translates to:
  /// **'تم حفظ التغييرات'**
  String get changesSaved;

  /// No description provided for @changesSavedBody.
  ///
  /// In ar, this message translates to:
  /// **'بياناتك الشخصية صارت محدّثة'**
  String get changesSavedBody;

  /// No description provided for @noChanges.
  ///
  /// In ar, this message translates to:
  /// **'ما غيّرت ولا اشي'**
  String get noChanges;

  /// No description provided for @cityHint.
  ///
  /// In ar, this message translates to:
  /// **'اختار مدينتك'**
  String get cityHint;

  /// No description provided for @currentNumber.
  ///
  /// In ar, this message translates to:
  /// **'رقمك الحالي'**
  String get currentNumber;

  /// No description provided for @verifiedShort.
  ///
  /// In ar, this message translates to:
  /// **'موثّق'**
  String get verifiedShort;

  /// No description provided for @newNumber.
  ///
  /// In ar, this message translates to:
  /// **'الرقم الجديد'**
  String get newNumber;

  /// No description provided for @newNumberHelper.
  ///
  /// In ar, this message translates to:
  /// **'رح نرسلك رمز تحقق على الرقم الجديد'**
  String get newNumberHelper;

  /// No description provided for @sendVerificationCode.
  ///
  /// In ar, this message translates to:
  /// **'إرسال رمز التحقق'**
  String get sendVerificationCode;

  /// No description provided for @codeSentTitle.
  ///
  /// In ar, this message translates to:
  /// **'أرسلنا رمز التحقق'**
  String get codeSentTitle;

  /// No description provided for @codeSentBody.
  ///
  /// In ar, this message translates to:
  /// **'دخّل الرمز اللي وصلك على الرقم الجديد'**
  String get codeSentBody;

  /// No description provided for @confirmNewNumber.
  ///
  /// In ar, this message translates to:
  /// **'تأكيد الرقم الجديد'**
  String get confirmNewNumber;

  /// No description provided for @otpSentTo.
  ///
  /// In ar, this message translates to:
  /// **'بعتنالك رمز من 4 أرقام على {phone}'**
  String otpSentTo(String phone);

  /// No description provided for @phoneChanged.
  ///
  /// In ar, this message translates to:
  /// **'تم تغيير رقم الجوال'**
  String get phoneChanged;

  /// No description provided for @phoneChangedBody.
  ///
  /// In ar, this message translates to:
  /// **'صار رقمك الجديد {phone}'**
  String phoneChangedBody(String phone);

  /// No description provided for @changePasswordTitle.
  ///
  /// In ar, this message translates to:
  /// **'تغيير كلمة المرور'**
  String get changePasswordTitle;

  /// No description provided for @currentPasswordLabel.
  ///
  /// In ar, this message translates to:
  /// **'كلمة المرور الحالية'**
  String get currentPasswordLabel;

  /// No description provided for @passwordRulesHelper.
  ///
  /// In ar, this message translates to:
  /// **'8 أحرف على الأقل، وفيها حرف كبير ورقم'**
  String get passwordRulesHelper;

  /// No description provided for @passwordWeak.
  ///
  /// In ar, this message translates to:
  /// **'لازم تكون 8 أحرف على الأقل وفيها حرف كبير ورقم'**
  String get passwordWeak;

  /// No description provided for @passwordMismatch.
  ///
  /// In ar, this message translates to:
  /// **'الكلمتين مش متطابقتين'**
  String get passwordMismatch;

  /// No description provided for @updatePassword.
  ///
  /// In ar, this message translates to:
  /// **'تحديث كلمة المرور'**
  String get updatePassword;

  /// No description provided for @passwordUpdated.
  ///
  /// In ar, this message translates to:
  /// **'تم تحديث كلمة المرور'**
  String get passwordUpdated;

  /// No description provided for @passwordUpdatedBody.
  ///
  /// In ar, this message translates to:
  /// **'استخدمها بالمرة الجاية لما تسجّل دخول'**
  String get passwordUpdatedBody;

  /// No description provided for @protectionTitle.
  ///
  /// In ar, this message translates to:
  /// **'الحماية'**
  String get protectionTitle;

  /// No description provided for @twoFactorTitle.
  ///
  /// In ar, this message translates to:
  /// **'التحقق بخطوتين'**
  String get twoFactorTitle;

  /// No description provided for @twoFactorBody.
  ///
  /// In ar, this message translates to:
  /// **'رمز على جوالك مع كل تسجيل دخول'**
  String get twoFactorBody;

  /// No description provided for @biometricTitle.
  ///
  /// In ar, this message translates to:
  /// **'الدخول بالبصمة / الوجه'**
  String get biometricTitle;

  /// No description provided for @biometricBody.
  ///
  /// In ar, this message translates to:
  /// **'افتح التطبيق بدون كلمة مرور'**
  String get biometricBody;

  /// No description provided for @devicesTitle.
  ///
  /// In ar, this message translates to:
  /// **'الأجهزة المسجّل منها'**
  String get devicesTitle;

  /// No description provided for @thisDeviceActive.
  ///
  /// In ar, this message translates to:
  /// **'هذا الجهاز · نشط الآن'**
  String get thisDeviceActive;

  /// No description provided for @lastActive.
  ///
  /// In ar, this message translates to:
  /// **'آخر نشاط {time}'**
  String lastActive(String time);

  /// No description provided for @signOutDevice.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل خروج'**
  String get signOutDevice;

  /// No description provided for @deviceSignedOut.
  ///
  /// In ar, this message translates to:
  /// **'طلع {name} من حسابك'**
  String deviceSignedOut(String name);

  /// No description provided for @verifyHeroTitle.
  ///
  /// In ar, this message translates to:
  /// **'وثّق حسابك وخلّي البائعين يثقوا فيك'**
  String get verifyHeroTitle;

  /// No description provided for @verifyHeroBody.
  ///
  /// In ar, this message translates to:
  /// **'الحسابات الموثّقة بتاخذ ردود أسرع وأولوية بالسوم'**
  String get verifyHeroBody;

  /// No description provided for @verifyProgress.
  ///
  /// In ar, this message translates to:
  /// **'{done} من {total}'**
  String verifyProgress(int done, int total);

  /// No description provided for @stepPhoneTitle.
  ///
  /// In ar, this message translates to:
  /// **'رقم الجوال'**
  String get stepPhoneTitle;

  /// No description provided for @stepDone.
  ///
  /// In ar, this message translates to:
  /// **'تم التوثيق'**
  String get stepDone;

  /// No description provided for @stepIdentityTitle.
  ///
  /// In ar, this message translates to:
  /// **'الهوية الوطنية / الإقامة'**
  String get stepIdentityTitle;

  /// No description provided for @stepIdentityBody.
  ///
  /// In ar, this message translates to:
  /// **'ارفع صورة الهوية من الأمام والخلف'**
  String get stepIdentityBody;

  /// No description provided for @stepSelfieTitle.
  ///
  /// In ar, this message translates to:
  /// **'صورة شخصية (سيلفي)'**
  String get stepSelfieTitle;

  /// No description provided for @stepSelfieBody.
  ///
  /// In ar, this message translates to:
  /// **'للتأكد إنك صاحب الهوية'**
  String get stepSelfieBody;

  /// No description provided for @startAction.
  ///
  /// In ar, this message translates to:
  /// **'ابدأ'**
  String get startAction;

  /// No description provided for @nationalId.
  ///
  /// In ar, this message translates to:
  /// **'هوية وطنية'**
  String get nationalId;

  /// No description provided for @residency.
  ///
  /// In ar, this message translates to:
  /// **'إقامة'**
  String get residency;

  /// No description provided for @idNumber.
  ///
  /// In ar, this message translates to:
  /// **'رقم الهوية'**
  String get idNumber;

  /// No description provided for @residencyNumber.
  ///
  /// In ar, this message translates to:
  /// **'رقم الإقامة'**
  String get residencyNumber;

  /// No description provided for @idNumberHint.
  ///
  /// In ar, this message translates to:
  /// **'10 أرقام'**
  String get idNumberHint;

  /// No description provided for @idNumberInvalid.
  ///
  /// In ar, this message translates to:
  /// **'الرقم لازم يكون 10 أرقام'**
  String get idNumberInvalid;

  /// No description provided for @idFront.
  ///
  /// In ar, this message translates to:
  /// **'الوجه الأمامي'**
  String get idFront;

  /// No description provided for @idBack.
  ///
  /// In ar, this message translates to:
  /// **'الوجه الخلفي'**
  String get idBack;

  /// No description provided for @uploaded.
  ///
  /// In ar, this message translates to:
  /// **'تم الرفع ✓'**
  String get uploaded;

  /// No description provided for @retake.
  ///
  /// In ar, this message translates to:
  /// **'إعادة التصوير'**
  String get retake;

  /// No description provided for @deleteAction2.
  ///
  /// In ar, this message translates to:
  /// **'حذف'**
  String get deleteAction2;

  /// No description provided for @captureSide.
  ///
  /// In ar, this message translates to:
  /// **'صوّر {side} أو ارفع صورة'**
  String captureSide(String side);

  /// No description provided for @imageRules.
  ///
  /// In ar, this message translates to:
  /// **'JPG أو PNG · أقل من 5MB'**
  String get imageRules;

  /// No description provided for @openCamera.
  ///
  /// In ar, this message translates to:
  /// **'افتح الكاميرا'**
  String get openCamera;

  /// No description provided for @fromGallery.
  ///
  /// In ar, this message translates to:
  /// **'من المعرض'**
  String get fromGallery;

  /// No description provided for @idTipCorners.
  ///
  /// In ar, this message translates to:
  /// **'كل زوايا الهوية باينة وواضحة'**
  String get idTipCorners;

  /// No description provided for @idTipGlare.
  ///
  /// In ar, this message translates to:
  /// **'بدون انعكاس ضوء أو فلاش'**
  String get idTipGlare;

  /// No description provided for @idTipValid.
  ///
  /// In ar, this message translates to:
  /// **'الهوية سارية المفعول'**
  String get idTipValid;

  /// No description provided for @continueToSelfie.
  ///
  /// In ar, this message translates to:
  /// **'متابعة للسيلفي'**
  String get continueToSelfie;

  /// No description provided for @dataEncrypted.
  ///
  /// In ar, this message translates to:
  /// **'بياناتك مشفّرة ومش رح تنعرض لحدا'**
  String get dataEncrypted;

  /// No description provided for @uploadBothSides.
  ///
  /// In ar, this message translates to:
  /// **'ارفع الوجهين قبل ما تكمّل'**
  String get uploadBothSides;

  /// No description provided for @selfieTitle.
  ///
  /// In ar, this message translates to:
  /// **'حط وجهك جوّا الإطار'**
  String get selfieTitle;

  /// No description provided for @selfieBody.
  ///
  /// In ar, this message translates to:
  /// **'بنقارن صورتك مع صورة الهوية للتأكد إنك صاحبها'**
  String get selfieBody;

  /// No description provided for @faceDetected.
  ///
  /// In ar, this message translates to:
  /// **'تم التعرّف على الوجه'**
  String get faceDetected;

  /// No description provided for @selfieTipStraight.
  ///
  /// In ar, this message translates to:
  /// **'وجهك مستقيم'**
  String get selfieTipStraight;

  /// No description provided for @selfieTipLight.
  ///
  /// In ar, this message translates to:
  /// **'إضاءة منيحة'**
  String get selfieTipLight;

  /// No description provided for @selfieTipGlasses.
  ///
  /// In ar, this message translates to:
  /// **'بدون نظارات شمسية'**
  String get selfieTipGlasses;

  /// No description provided for @takeSelfie.
  ///
  /// In ar, this message translates to:
  /// **'التقط السيلفي'**
  String get takeSelfie;

  /// No description provided for @sendSelfie.
  ///
  /// In ar, this message translates to:
  /// **'إرسال للمراجعة'**
  String get sendSelfie;

  /// No description provided for @verificationSentTitle.
  ///
  /// In ar, this message translates to:
  /// **'طلبك وصل وقيد المراجعة'**
  String get verificationSentTitle;

  /// No description provided for @verificationSentBody.
  ///
  /// In ar, this message translates to:
  /// **'رح نراجع مستنداتك خلال 24 ساعة، ورح يوصلك إشعار أول ما يتوثّق حسابك.'**
  String get verificationSentBody;

  /// No description provided for @stepIdentityShort.
  ///
  /// In ar, this message translates to:
  /// **'الهوية الوطنية'**
  String get stepIdentityShort;

  /// No description provided for @backToAccount.
  ///
  /// In ar, this message translates to:
  /// **'تمام، رجوع لحسابي'**
  String get backToAccount;

  /// No description provided for @muteNotificationsTitle.
  ///
  /// In ar, this message translates to:
  /// **'كتم الإشعارات'**
  String get muteNotificationsTitle;

  /// No description provided for @muteAllTitle.
  ///
  /// In ar, this message translates to:
  /// **'كتم كل الإشعارات'**
  String get muteAllTitle;

  /// No description provided for @muteAllBody.
  ///
  /// In ar, this message translates to:
  /// **'ما رح يوصلك ولا إشعار من التطبيق'**
  String get muteAllBody;

  /// No description provided for @muteProjectsTitle.
  ///
  /// In ar, this message translates to:
  /// **'كتم إشعارات المشاريع'**
  String get muteProjectsTitle;

  /// No description provided for @muteProjectsBody.
  ///
  /// In ar, this message translates to:
  /// **'المشاريع الجديدة وتغيّر الأسعار بالأقسام اللي بتهمك'**
  String get muteProjectsBody;

  /// No description provided for @muteFollowedTitle.
  ///
  /// In ar, this message translates to:
  /// **'كتم أشخاص بتتابعهم'**
  String get muteFollowedTitle;

  /// No description provided for @mutedCount.
  ///
  /// In ar, this message translates to:
  /// **'مكتوم: {muted} من {total}'**
  String mutedCount(int muted, int total);

  /// No description provided for @appNotificationsTitle.
  ///
  /// In ar, this message translates to:
  /// **'إشعارات التطبيق'**
  String get appNotificationsTitle;

  /// No description provided for @notifAuctionTitle.
  ///
  /// In ar, this message translates to:
  /// **'السوم'**
  String get notifAuctionTitle;

  /// No description provided for @notifAuctionBody.
  ///
  /// In ar, this message translates to:
  /// **'حدا سام أعلى منك، باقي وقت قليل، فزت بالسوم'**
  String get notifAuctionBody;

  /// No description provided for @notifMessagesTitle.
  ///
  /// In ar, this message translates to:
  /// **'الرسائل'**
  String get notifMessagesTitle;

  /// No description provided for @notifMessagesBody.
  ///
  /// In ar, this message translates to:
  /// **'رسالة جديدة من بائع'**
  String get notifMessagesBody;

  /// No description provided for @notifFollowingTitle.
  ///
  /// In ar, this message translates to:
  /// **'المتابَعين'**
  String get notifFollowingTitle;

  /// No description provided for @notifFollowingBody.
  ///
  /// In ar, this message translates to:
  /// **'بائع بتتابعه نزّل مشروع جديد'**
  String get notifFollowingBody;

  /// No description provided for @notifMyAdsTitle.
  ///
  /// In ar, this message translates to:
  /// **'إعلاناتي'**
  String get notifMyAdsTitle;

  /// No description provided for @notifMyAdsBody.
  ///
  /// In ar, this message translates to:
  /// **'حد راسلك على إعلانك، انقبل إعلانك أو قرّب يخلص'**
  String get notifMyAdsBody;

  /// No description provided for @notifPriceTitle.
  ///
  /// In ar, this message translates to:
  /// **'تنبيهات الأسعار'**
  String get notifPriceTitle;

  /// No description provided for @notifPriceBody.
  ///
  /// In ar, this message translates to:
  /// **'نزل سعر مشروع بالمفضلة'**
  String get notifPriceBody;

  /// No description provided for @notifOffersTitle.
  ///
  /// In ar, this message translates to:
  /// **'عروض وأخبار إتمام'**
  String get notifOffersTitle;

  /// No description provided for @channelsTitle.
  ///
  /// In ar, this message translates to:
  /// **'قنوات التواصل'**
  String get channelsTitle;

  /// No description provided for @channelSms.
  ///
  /// In ar, this message translates to:
  /// **'رسائل SMS'**
  String get channelSms;

  /// No description provided for @channelWhatsapp.
  ///
  /// In ar, this message translates to:
  /// **'واتساب'**
  String get channelWhatsapp;

  /// No description provided for @dndTitle.
  ///
  /// In ar, this message translates to:
  /// **'وضع عدم الإزعاج'**
  String get dndTitle;

  /// No description provided for @dndBody.
  ///
  /// In ar, this message translates to:
  /// **'كتم الإشعارات من 11:00 م لحد 7:00 ص'**
  String get dndBody;

  /// No description provided for @muteFollowedHint.
  ///
  /// In ar, this message translates to:
  /// **'اختار مين بدك تكتم إشعاراته. رح تضل متابعه وبتشوف إعلاناته، بس ما بيوصلك تنبيه.'**
  String get muteFollowedHint;

  /// No description provided for @mutedSellerBody.
  ///
  /// In ar, this message translates to:
  /// **'الإشعارات مكتومة'**
  String get mutedSellerBody;

  /// No description provided for @activeSellerBody.
  ///
  /// In ar, this message translates to:
  /// **'بيوصلك إشعار لما ينزّل مشروع'**
  String get activeSellerBody;

  /// No description provided for @noFollowedMatch.
  ///
  /// In ar, this message translates to:
  /// **'ما لقينا حدا بهالاسم'**
  String get noFollowedMatch;

  /// No description provided for @arabicName.
  ///
  /// In ar, this message translates to:
  /// **'العربية'**
  String get arabicName;

  /// No description provided for @englishName.
  ///
  /// In ar, this message translates to:
  /// **'English'**
  String get englishName;

  /// No description provided for @saveAction.
  ///
  /// In ar, this message translates to:
  /// **'حفظ'**
  String get saveAction;

  /// No description provided for @countryLabel.
  ///
  /// In ar, this message translates to:
  /// **'الدولة'**
  String get countryLabel;

  /// No description provided for @currencyOf.
  ///
  /// In ar, this message translates to:
  /// **'العملة: {name} ({symbol})'**
  String currencyOf(String name, String symbol);

  /// No description provided for @countryNote.
  ///
  /// In ar, this message translates to:
  /// **'الأسعار والمشاريع اللي بتشوفها بتتغير حسب الدولة المختارة'**
  String get countryNote;

  /// No description provided for @themeLight.
  ///
  /// In ar, this message translates to:
  /// **'فاتح'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In ar, this message translates to:
  /// **'داكن'**
  String get themeDark;

  /// No description provided for @themeSystem.
  ///
  /// In ar, this message translates to:
  /// **'تلقائي'**
  String get themeSystem;

  /// No description provided for @preferenceSaved.
  ///
  /// In ar, this message translates to:
  /// **'تم الحفظ'**
  String get preferenceSaved;

  /// No description provided for @helpSearchHint.
  ///
  /// In ar, this message translates to:
  /// **'كيف بنقدر نساعدك؟'**
  String get helpSearchHint;

  /// No description provided for @faqTitle.
  ///
  /// In ar, this message translates to:
  /// **'الأسئلة الشائعة'**
  String get faqTitle;

  /// No description provided for @faqAuction.
  ///
  /// In ar, this message translates to:
  /// **'السوم'**
  String get faqAuction;

  /// No description provided for @faqContact.
  ///
  /// In ar, this message translates to:
  /// **'التواصل'**
  String get faqContact;

  /// No description provided for @faqSecurity.
  ///
  /// In ar, this message translates to:
  /// **'الأمان'**
  String get faqSecurity;

  /// No description provided for @faqAccount.
  ///
  /// In ar, this message translates to:
  /// **'الحساب'**
  String get faqAccount;

  /// No description provided for @faqBuying.
  ///
  /// In ar, this message translates to:
  /// **'الشراء والتقبيل'**
  String get faqBuying;

  /// No description provided for @faqEmpty.
  ///
  /// In ar, this message translates to:
  /// **'ما لقينا جواب، تواصل معنا وبنساعدك'**
  String get faqEmpty;

  /// No description provided for @supportHeroTitle.
  ///
  /// In ar, this message translates to:
  /// **'فريق إتمام جاهز يساعدك'**
  String get supportHeroTitle;

  /// No description provided for @supportHours.
  ///
  /// In ar, this message translates to:
  /// **'متواجدين يومياً من {from} الصبح لـ {to} بالليل'**
  String supportHours(int from, int to);

  /// No description provided for @liveChat.
  ///
  /// In ar, this message translates to:
  /// **'محادثة مباشرة'**
  String get liveChat;

  /// No description provided for @avgReply.
  ///
  /// In ar, this message translates to:
  /// **'متوسط الرد: {minutes} دقائق'**
  String avgReply(int minutes);

  /// No description provided for @emailUs.
  ///
  /// In ar, this message translates to:
  /// **'البريد الإلكتروني'**
  String get emailUs;

  /// No description provided for @lastUpdated.
  ///
  /// In ar, this message translates to:
  /// **'آخر تحديث: {date}'**
  String lastUpdated(String date);

  /// No description provided for @couldNotOpen.
  ///
  /// In ar, this message translates to:
  /// **'ما قدرنا نفتح التطبيق'**
  String get couldNotOpen;

  /// No description provided for @supportName.
  ///
  /// In ar, this message translates to:
  /// **'دعم إتمام'**
  String get supportName;

  /// No description provided for @quickVerification.
  ///
  /// In ar, this message translates to:
  /// **'توثيق الحساب'**
  String get quickVerification;

  /// No description provided for @quickAuctionQuestion.
  ///
  /// In ar, this message translates to:
  /// **'سؤال عن السوم'**
  String get quickAuctionQuestion;

  /// No description provided for @quickMyListing.
  ///
  /// In ar, this message translates to:
  /// **'مشكلة بإعلاني'**
  String get quickMyListing;

  /// No description provided for @quickPayment.
  ///
  /// In ar, this message translates to:
  /// **'مشكلة بالدفع'**
  String get quickPayment;

  /// No description provided for @quickReport.
  ///
  /// In ar, this message translates to:
  /// **'بلاغ'**
  String get quickReport;

  /// No description provided for @logoutTitle.
  ///
  /// In ar, this message translates to:
  /// **'بدك تسجّل خروج؟'**
  String get logoutTitle;

  /// No description provided for @logoutBody.
  ///
  /// In ar, this message translates to:
  /// **'بتقدر ترجع تدخل بأي وقت برقم جوالك وكلمة المرور.'**
  String get logoutBody;

  /// No description provided for @deleteAccountTitle.
  ///
  /// In ar, this message translates to:
  /// **'حذف الحساب نهائياً؟'**
  String get deleteAccountTitle;

  /// No description provided for @deleteAccountBody.
  ///
  /// In ar, this message translates to:
  /// **'رح تنحذف كل بياناتك وسوماتك ورسائلك ومتابعاتك، وما في طريقة ترجعها.'**
  String get deleteAccountBody;

  /// No description provided for @deleteReasonLabel.
  ///
  /// In ar, this message translates to:
  /// **'ليش بدك تحذف حسابك؟ (اختياري)'**
  String get deleteReasonLabel;

  /// No description provided for @deleteReasonHint.
  ///
  /// In ar, this message translates to:
  /// **'اختار السبب'**
  String get deleteReasonHint;

  /// No description provided for @deleteReasonNotUseful.
  ///
  /// In ar, this message translates to:
  /// **'ما لقيت اللي بدور عليه'**
  String get deleteReasonNotUseful;

  /// No description provided for @deleteReasonDone.
  ///
  /// In ar, this message translates to:
  /// **'خلصت صفقتي'**
  String get deleteReasonDone;

  /// No description provided for @deleteReasonNotifications.
  ///
  /// In ar, this message translates to:
  /// **'إشعارات كثير'**
  String get deleteReasonNotifications;

  /// No description provided for @deleteReasonPrivacy.
  ///
  /// In ar, this message translates to:
  /// **'قلقان على خصوصيتي'**
  String get deleteReasonPrivacy;

  /// No description provided for @deleteReasonOther.
  ///
  /// In ar, this message translates to:
  /// **'سبب ثاني'**
  String get deleteReasonOther;

  /// No description provided for @deleteAccountConfirm.
  ///
  /// In ar, this message translates to:
  /// **'حذف الحساب نهائياً'**
  String get deleteAccountConfirm;

  /// No description provided for @accountDeleted.
  ///
  /// In ar, this message translates to:
  /// **'انحذف حسابك'**
  String get accountDeleted;

  /// No description provided for @reportsAll.
  ///
  /// In ar, this message translates to:
  /// **'كل البلاغات'**
  String get reportsAll;

  /// No description provided for @reportStatusReview.
  ///
  /// In ar, this message translates to:
  /// **'قيد المراجعة'**
  String get reportStatusReview;

  /// No description provided for @reportStatusResolved.
  ///
  /// In ar, this message translates to:
  /// **'تم الحل'**
  String get reportStatusResolved;

  /// No description provided for @reportStatusRejected.
  ///
  /// In ar, this message translates to:
  /// **'مرفوض'**
  String get reportStatusRejected;

  /// No description provided for @reportFilterAll.
  ///
  /// In ar, this message translates to:
  /// **'الكل'**
  String get reportFilterAll;

  /// No description provided for @reportAboutChat.
  ///
  /// In ar, this message translates to:
  /// **'بلاغ عن محادثة · {name}'**
  String reportAboutChat(String name);

  /// No description provided for @reportAboutListing.
  ///
  /// In ar, this message translates to:
  /// **'بلاغ عن إعلان · {name}'**
  String reportAboutListing(String name);

  /// No description provided for @reportAboutSeller.
  ///
  /// In ar, this message translates to:
  /// **'بلاغ عن بائع · {name}'**
  String reportAboutSeller(String name);

  /// No description provided for @reportReasonLine.
  ///
  /// In ar, this message translates to:
  /// **'السبب: {reason}'**
  String reportReasonLine(String reason);

  /// No description provided for @reportListingLine.
  ///
  /// In ar, this message translates to:
  /// **'إعلان رقم {number} · السبب: {reason}'**
  String reportListingLine(String number, String reason);

  /// No description provided for @reportDetailsAction.
  ///
  /// In ar, this message translates to:
  /// **'التفاصيل'**
  String get reportDetailsAction;

  /// No description provided for @noReports.
  ///
  /// In ar, this message translates to:
  /// **'ما عندك بلاغات'**
  String get noReports;

  /// No description provided for @noReportsBody.
  ///
  /// In ar, this message translates to:
  /// **'لما تبلّغ عن إعلان أو بائع أو محادثة، بتتابع البلاغ من هون'**
  String get noReportsBody;

  /// No description provided for @reportDetailsTitle.
  ///
  /// In ar, this message translates to:
  /// **'تفاصيل البلاغ'**
  String get reportDetailsTitle;

  /// No description provided for @listingLine.
  ///
  /// In ar, this message translates to:
  /// **'إعلان رقم {number}'**
  String listingLine(String number);

  /// No description provided for @reportType.
  ///
  /// In ar, this message translates to:
  /// **'نوع البلاغ'**
  String get reportType;

  /// No description provided for @reportTypeChat.
  ///
  /// In ar, this message translates to:
  /// **'بلاغ عن محادثة'**
  String get reportTypeChat;

  /// No description provided for @reportTypeListing.
  ///
  /// In ar, this message translates to:
  /// **'بلاغ عن إعلان'**
  String get reportTypeListing;

  /// No description provided for @reportTypeSeller.
  ///
  /// In ar, this message translates to:
  /// **'بلاغ عن بائع'**
  String get reportTypeSeller;

  /// No description provided for @reasonLabel.
  ///
  /// In ar, this message translates to:
  /// **'السبب'**
  String get reasonLabel;

  /// No description provided for @sentAtLabel.
  ///
  /// In ar, this message translates to:
  /// **'تاريخ الإرسال'**
  String get sentAtLabel;

  /// No description provided for @whatYouWrote.
  ///
  /// In ar, this message translates to:
  /// **'اللي كتبته'**
  String get whatYouWrote;

  /// No description provided for @attachmentsCount.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =1{صورة مرفقة} =2{صورتين مرفقات} few{{count} صور مرفقات} other{{count} صورة مرفقات}}'**
  String attachmentsCount(int count);

  /// No description provided for @reportStagesTitle.
  ///
  /// In ar, this message translates to:
  /// **'مراحل البلاغ'**
  String get reportStagesTitle;

  /// No description provided for @adminReplyTitle.
  ///
  /// In ar, this message translates to:
  /// **'ردّ إدارة إتمام'**
  String get adminReplyTitle;

  /// No description provided for @actionTaken.
  ///
  /// In ar, this message translates to:
  /// **'الإجراء: {action}'**
  String actionTaken(String action);

  /// No description provided for @wasHelpful.
  ///
  /// In ar, this message translates to:
  /// **'كان الرد مفيد؟'**
  String get wasHelpful;

  /// No description provided for @helpfulYes.
  ///
  /// In ar, this message translates to:
  /// **'آه 👍'**
  String get helpfulYes;

  /// No description provided for @helpfulNo.
  ///
  /// In ar, this message translates to:
  /// **'لا 👎'**
  String get helpfulNo;

  /// No description provided for @thanksFeedback.
  ///
  /// In ar, this message translates to:
  /// **'شكراً على رأيك'**
  String get thanksFeedback;

  /// No description provided for @askSupport.
  ///
  /// In ar, this message translates to:
  /// **'عندك سؤال؟ تواصل مع الدعم'**
  String get askSupport;

  /// No description provided for @greetingWelcome.
  ///
  /// In ar, this message translates to:
  /// **'أهلاً وسهلاً بك 👋'**
  String get greetingWelcome;

  /// No description provided for @verifyStepOf.
  ///
  /// In ar, this message translates to:
  /// **'خطوة {step} من {total}'**
  String verifyStepOf(int step, int total);

  /// No description provided for @reportCodeLabel.
  ///
  /// In ar, this message translates to:
  /// **'رقم البلاغ {code}'**
  String reportCodeLabel(String code);

  /// No description provided for @addAdTitle.
  ///
  /// In ar, this message translates to:
  /// **'أضف إعلانك'**
  String get addAdTitle;

  /// No description provided for @addAdTypeQuestion.
  ///
  /// In ar, this message translates to:
  /// **'شو نوع الإعلان اللي بدك تنشره؟'**
  String get addAdTypeQuestion;

  /// No description provided for @addAdStep.
  ///
  /// In ar, this message translates to:
  /// **'خطوة {step} من {total}'**
  String addAdStep(int step, int total);

  /// No description provided for @addAdBack.
  ///
  /// In ar, this message translates to:
  /// **'رجوع'**
  String get addAdBack;

  /// No description provided for @addAdTypeSale.
  ///
  /// In ar, this message translates to:
  /// **'بيع وتقبيل'**
  String get addAdTypeSale;

  /// No description provided for @addAdTypeSaleTag.
  ///
  /// In ar, this message translates to:
  /// **'مشروع عام'**
  String get addAdTypeSaleTag;

  /// No description provided for @addAdTypeSaleBody.
  ///
  /// In ar, this message translates to:
  /// **'بيع مشروعك كامل أو تقبيله بسعر ثابت أو قابل للتفاوض'**
  String get addAdTypeSaleBody;

  /// No description provided for @addAdTypePrivate.
  ///
  /// In ar, this message translates to:
  /// **'مشروع خاص'**
  String get addAdTypePrivate;

  /// No description provided for @addAdTypePrivateTag.
  ///
  /// In ar, this message translates to:
  /// **'سرّي'**
  String get addAdTypePrivateTag;

  /// No description provided for @addAdTypePrivateBody.
  ///
  /// In ar, this message translates to:
  /// **'اعرض مشروعك للمستثمرين الجادين بس، بدون ما تكشف كل التفاصيل'**
  String get addAdTypePrivateBody;

  /// No description provided for @addAdTypeAuction.
  ///
  /// In ar, this message translates to:
  /// **'سوم'**
  String get addAdTypeAuction;

  /// No description provided for @addAdTypeAuctionTag.
  ///
  /// In ar, this message translates to:
  /// **'مزاد'**
  String get addAdTypeAuctionTag;

  /// No description provided for @addAdTypeAuctionBody.
  ///
  /// In ar, this message translates to:
  /// **'خلّي المشترين يتنافسوا على مشروعك لحد ما يوصل لأعلى سعر'**
  String get addAdTypeAuctionBody;

  /// No description provided for @addAdTypeRent.
  ///
  /// In ar, this message translates to:
  /// **'إيجار'**
  String get addAdTypeRent;

  /// No description provided for @addAdTypeRentTag.
  ///
  /// In ar, this message translates to:
  /// **'يومي · شهري · سنوي'**
  String get addAdTypeRentTag;

  /// No description provided for @addAdTypeRentBody.
  ///
  /// In ar, this message translates to:
  /// **'أجّر محل، شقة، شاليه أو أرض، وانت بتحدد مدد الإيجار والأسعار'**
  String get addAdTypeRentBody;

  /// No description provided for @addAdChipRestaurants.
  ///
  /// In ar, this message translates to:
  /// **'مطاعم'**
  String get addAdChipRestaurants;

  /// No description provided for @addAdChipShops.
  ///
  /// In ar, this message translates to:
  /// **'محلات'**
  String get addAdChipShops;

  /// No description provided for @addAdChipCompanies.
  ///
  /// In ar, this message translates to:
  /// **'شركات'**
  String get addAdChipCompanies;

  /// No description provided for @addAdChipChat.
  ///
  /// In ar, this message translates to:
  /// **'تواصل بالشات'**
  String get addAdChipChat;

  /// No description provided for @addAdChipWhatsapp.
  ///
  /// In ar, this message translates to:
  /// **'واتساب'**
  String get addAdChipWhatsapp;

  /// No description provided for @addAdChipOpeningPrice.
  ///
  /// In ar, this message translates to:
  /// **'سعر افتتاح'**
  String get addAdChipOpeningPrice;

  /// No description provided for @addAdChipDuration.
  ///
  /// In ar, this message translates to:
  /// **'مدة السوم'**
  String get addAdChipDuration;

  /// No description provided for @addAdChipApartments.
  ///
  /// In ar, this message translates to:
  /// **'شقق'**
  String get addAdChipApartments;

  /// No description provided for @addAdChipChalets.
  ///
  /// In ar, this message translates to:
  /// **'شاليهات'**
  String get addAdChipChalets;

  /// No description provided for @addAdReviewNote.
  ///
  /// In ar, this message translates to:
  /// **'كل إعلان بيتراجع من الإدارة وبينزل خلال 24 ساعة'**
  String get addAdReviewNote;

  /// No description provided for @addAdContinue.
  ///
  /// In ar, this message translates to:
  /// **'متابعة'**
  String get addAdContinue;

  /// No description provided for @addAdContinueWith.
  ///
  /// In ar, this message translates to:
  /// **'متابعة · {name}'**
  String addAdContinueWith(String name);

  /// No description provided for @addAdChooseCategory.
  ///
  /// In ar, this message translates to:
  /// **'اختر القسم'**
  String get addAdChooseCategory;

  /// No description provided for @addAdCategorySubtitleSale.
  ///
  /// In ar, this message translates to:
  /// **'بيع وتقبيل · كل قسم إله بيانات خاصة فيه'**
  String get addAdCategorySubtitleSale;

  /// No description provided for @addAdCategorySubtitleAuction.
  ///
  /// In ar, this message translates to:
  /// **'سوم · كل قسم إله بيانات خاصة فيه'**
  String get addAdCategorySubtitleAuction;

  /// No description provided for @addAdCategorySubtitlePrivate.
  ///
  /// In ar, this message translates to:
  /// **'مشروع خاص · بيانات مختصرة وسرّية'**
  String get addAdCategorySubtitlePrivate;

  /// No description provided for @addAdSearchCategory.
  ///
  /// In ar, this message translates to:
  /// **'ابحث عن قسم…'**
  String get addAdSearchCategory;

  /// No description provided for @addAdNoCategory.
  ///
  /// In ar, this message translates to:
  /// **'ما في قسم بهالاسم'**
  String get addAdNoCategory;

  /// No description provided for @addAdCategoryName.
  ///
  /// In ar, this message translates to:
  /// **'{key, select, restaurant{مطعم} cafe{مقهى} women_salon{صالون كوافير نساء} men_salon{صالون كوافير رجال} company{شركة} factory{مصنع} shop{محل} jewelry{مجوهرات} chalet{شاليه} project{مشروع} bakery{مخبز} kitchen{مطبخ} central_kitchen{مطبخ مركزي} platform{منصة إلكترونية} gym{نادي رياضي} flowers{ورد} perfumes{عطور وبخور} office{مكتب} clinic{عيادة طبية} license{رخصة تجارية} juice{عصائر} vacant_shop{خلو} clothes{ملابس} grocery{بقالة} sweets{حلويات} car_wash{غسيل سيارات} contracting{مقاولات} carpentry{منجرة} health_institute{معهد صحي} produce{خضار وفواكه} refreshments{مرطبات} cars{سيارات} electronics{أجهزة إلكترونية} animals{حيوانات} distinctive_plates{لوحة مميزة} other{أخرى}}'**
  String addAdCategoryName(String key);

  /// No description provided for @addAdRentType.
  ///
  /// In ar, this message translates to:
  /// **'{key, select, apartment{شقة} villa{فيلا} land{أرض} chalet{شاليه} room{غرفة} other{محل}}'**
  String addAdRentType(String key);

  /// No description provided for @addAdRentTypeTitle.
  ///
  /// In ar, this message translates to:
  /// **'نوع العقار'**
  String get addAdRentTypeTitle;

  /// No description provided for @addAdRentNote.
  ///
  /// In ar, this message translates to:
  /// **'إنت بتحدد مدد الإيجار (يومي · شهري · سنوي) وسعر كل مدة'**
  String get addAdRentNote;

  /// No description provided for @addAdSaleHeader.
  ///
  /// In ar, this message translates to:
  /// **'بيانات الإعلان · {name}'**
  String addAdSaleHeader(String name);

  /// No description provided for @addAdAuctionHeader.
  ///
  /// In ar, this message translates to:
  /// **'بيانات السوم · {name}'**
  String addAdAuctionHeader(String name);

  /// No description provided for @addAdPrivateHeader.
  ///
  /// In ar, this message translates to:
  /// **'مشروع خاص · {name}'**
  String addAdPrivateHeader(String name);

  /// No description provided for @addAdRentHeader.
  ///
  /// In ar, this message translates to:
  /// **'بيانات الإيجار · {name}'**
  String addAdRentHeader(String name);

  /// No description provided for @addAdProjectPhotos.
  ///
  /// In ar, this message translates to:
  /// **'صور المشروع'**
  String get addAdProjectPhotos;

  /// No description provided for @addAdPropertyPhotos.
  ///
  /// In ar, this message translates to:
  /// **'صور العقار'**
  String get addAdPropertyPhotos;

  /// No description provided for @addAdPhotosLimit.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =1{حتى صورة وحدة} =2{حتى صورتين} few{حتى {count} صور} other{حتى {count} صورة}}'**
  String addAdPhotosLimit(int count);

  /// No description provided for @addAdAddPhotos.
  ///
  /// In ar, this message translates to:
  /// **'أضف صور'**
  String get addAdAddPhotos;

  /// No description provided for @addAdPhotosFooter.
  ///
  /// In ar, this message translates to:
  /// **'أول صورة بتكون صورة الغلاف · اسحب الصور لترتيبها'**
  String get addAdPhotosFooter;

  /// No description provided for @addAdCover.
  ///
  /// In ar, this message translates to:
  /// **'الغلاف'**
  String get addAdCover;

  /// No description provided for @addAdRemove.
  ///
  /// In ar, this message translates to:
  /// **'حذف'**
  String get addAdRemove;

  /// No description provided for @addAdChange.
  ///
  /// In ar, this message translates to:
  /// **'تغيير'**
  String get addAdChange;

  /// No description provided for @addAdBasicInfo.
  ///
  /// In ar, this message translates to:
  /// **'المعلومات الأساسية'**
  String get addAdBasicInfo;

  /// No description provided for @addAdAdTitle.
  ///
  /// In ar, this message translates to:
  /// **'عنوان الإعلان'**
  String get addAdAdTitle;

  /// No description provided for @addAdShortDescription.
  ///
  /// In ar, this message translates to:
  /// **'وصف مختصر'**
  String get addAdShortDescription;

  /// No description provided for @addAdExample.
  ///
  /// In ar, this message translates to:
  /// **'مثال: {text}'**
  String addAdExample(String text);

  /// No description provided for @addAdCountry.
  ///
  /// In ar, this message translates to:
  /// **'الدولة'**
  String get addAdCountry;

  /// No description provided for @addAdCity.
  ///
  /// In ar, this message translates to:
  /// **'المدينة'**
  String get addAdCity;

  /// No description provided for @addAdChoose.
  ///
  /// In ar, this message translates to:
  /// **'اختار'**
  String get addAdChoose;

  /// No description provided for @addAdAddress.
  ///
  /// In ar, this message translates to:
  /// **'الحي والشارع'**
  String get addAdAddress;

  /// No description provided for @addAdDistrict.
  ///
  /// In ar, this message translates to:
  /// **'الحي'**
  String get addAdDistrict;

  /// No description provided for @addAdRequired.
  ///
  /// In ar, this message translates to:
  /// **'هاي الخانة مطلوبة'**
  String get addAdRequired;

  /// No description provided for @addAdCounter.
  ///
  /// In ar, this message translates to:
  /// **'{count} / {max}'**
  String addAdCounter(int count, int max);

  /// No description provided for @addAdPrice.
  ///
  /// In ar, this message translates to:
  /// **'السعر'**
  String get addAdPrice;

  /// No description provided for @addAdAskingPrice.
  ///
  /// In ar, this message translates to:
  /// **'السعر المطلوب'**
  String get addAdAskingPrice;

  /// No description provided for @addAdNegotiable.
  ///
  /// In ar, this message translates to:
  /// **'السعر قابل للتفاوض'**
  String get addAdNegotiable;

  /// No description provided for @addAdShareTitle.
  ///
  /// In ar, this message translates to:
  /// **'نسبة الحصة المعروضة'**
  String get addAdShareTitle;

  /// No description provided for @addAdShareFull.
  ///
  /// In ar, this message translates to:
  /// **'100% · بيع كامل'**
  String get addAdShareFull;

  /// No description provided for @addAdSharePartial.
  ///
  /// In ar, this message translates to:
  /// **'حصة جزئية'**
  String get addAdSharePartial;

  /// No description provided for @addAdShareQuestion.
  ///
  /// In ar, this message translates to:
  /// **'قديش النسبة اللي بدك تبيعها؟'**
  String get addAdShareQuestion;

  /// No description provided for @addAdShareNote.
  ///
  /// In ar, this message translates to:
  /// **'المشتري رح يشتري {percent}% من المشروع، وإنت بتضل شريك بـ {remaining}%'**
  String addAdShareNote(int percent, int remaining);

  /// No description provided for @addAdCategoryData.
  ///
  /// In ar, this message translates to:
  /// **'بيانات خاصة بالقسم'**
  String get addAdCategoryData;

  /// No description provided for @addAdTypeData.
  ///
  /// In ar, this message translates to:
  /// **'بيانات خاصة بالنوع'**
  String get addAdTypeData;

  /// No description provided for @addAdProjectStatus.
  ///
  /// In ar, this message translates to:
  /// **'حالة المشروع'**
  String get addAdProjectStatus;

  /// No description provided for @addAdProjectStage.
  ///
  /// In ar, this message translates to:
  /// **'مرحلة المشروع'**
  String get addAdProjectStage;

  /// No description provided for @addAdOwnership.
  ///
  /// In ar, this message translates to:
  /// **'الملكية والإيجار'**
  String get addAdOwnership;

  /// No description provided for @addAdOwnershipQuestion.
  ///
  /// In ar, this message translates to:
  /// **'المكان ملك ولا إيجار؟'**
  String get addAdOwnershipQuestion;

  /// No description provided for @addAdOwned.
  ///
  /// In ar, this message translates to:
  /// **'ملك'**
  String get addAdOwned;

  /// No description provided for @addAdLeased.
  ///
  /// In ar, this message translates to:
  /// **'إيجار'**
  String get addAdLeased;

  /// No description provided for @addAdLeaseExpired.
  ///
  /// In ar, this message translates to:
  /// **'إيجار منتهي'**
  String get addAdLeaseExpired;

  /// No description provided for @addAdDeedAvailable.
  ///
  /// In ar, this message translates to:
  /// **'صك الملكية متوفر وباسم البائع'**
  String get addAdDeedAvailable;

  /// No description provided for @addAdOwnedNote.
  ///
  /// In ar, this message translates to:
  /// **'المكان ملك · ما في إيجار سنوي على المشتري، والملكية بتنتقل مع الصفقة'**
  String get addAdOwnedNote;

  /// No description provided for @addAdAnnualRent.
  ///
  /// In ar, this message translates to:
  /// **'الإيجار السنوي'**
  String get addAdAnnualRent;

  /// No description provided for @addAdLeaseRemaining.
  ///
  /// In ar, this message translates to:
  /// **'مدة العقد المتبقية'**
  String get addAdLeaseRemaining;

  /// No description provided for @addAdLeaseRemainingHint.
  ///
  /// In ar, this message translates to:
  /// **'6 سنوات'**
  String get addAdLeaseRemainingHint;

  /// No description provided for @addAdLeaseEnd.
  ///
  /// In ar, this message translates to:
  /// **'تاريخ انتهاء الإيجار السنوي'**
  String get addAdLeaseEnd;

  /// No description provided for @addAdLastAnnualRent.
  ///
  /// In ar, this message translates to:
  /// **'قيمة الإيجار السنوي (آخر عقد)'**
  String get addAdLastAnnualRent;

  /// No description provided for @addAdContractEnd.
  ///
  /// In ar, this message translates to:
  /// **'تاريخ انتهاء العقد'**
  String get addAdContractEnd;

  /// No description provided for @addAdExpiredNote.
  ///
  /// In ar, this message translates to:
  /// **'العقد منتهي · المشتري بيجدد العقد مع المالك بنفس قيمة الإيجار أو حسب الاتفاق'**
  String get addAdExpiredNote;

  /// No description provided for @addAdPickDate.
  ///
  /// In ar, this message translates to:
  /// **'اختر التاريخ'**
  String get addAdPickDate;

  /// No description provided for @addAdFullDescriptionTitle.
  ///
  /// In ar, this message translates to:
  /// **'الوصف الكامل'**
  String get addAdFullDescriptionTitle;

  /// No description provided for @addAdFullDescriptionProject.
  ///
  /// In ar, this message translates to:
  /// **'اكتب وصف كامل للمشروع'**
  String get addAdFullDescriptionProject;

  /// No description provided for @addAdFullDescription.
  ///
  /// In ar, this message translates to:
  /// **'اكتب وصف كامل'**
  String get addAdFullDescription;

  /// No description provided for @addAdDescriptionHintSale.
  ///
  /// In ar, this message translates to:
  /// **'احكي عن الموقع، الزبائن، التشطيب، العمالة، وأي إشي بيهم المشتري…'**
  String get addAdDescriptionHintSale;

  /// No description provided for @addAdDescriptionHintAuction.
  ///
  /// In ar, this message translates to:
  /// **'احكي عن الموقع، الزبائن، التشطيب، العمالة، وأي إشي بيهم المزايدين…'**
  String get addAdDescriptionHintAuction;

  /// No description provided for @addAdDescriptionHintRent.
  ///
  /// In ar, this message translates to:
  /// **'احكي عن العقار، الحي، التشطيب، والخدمات القريبة…'**
  String get addAdDescriptionHintRent;

  /// No description provided for @addAdIncludes.
  ///
  /// In ar, this message translates to:
  /// **'يشمل البيع'**
  String get addAdIncludes;

  /// No description provided for @addAdIncludesHint.
  ///
  /// In ar, this message translates to:
  /// **'اختار كل اللي داخل بالصفقة'**
  String get addAdIncludesHint;

  /// No description provided for @addAdAddItem.
  ///
  /// In ar, this message translates to:
  /// **'أضف عنصر'**
  String get addAdAddItem;

  /// No description provided for @addAdAmenities.
  ///
  /// In ar, this message translates to:
  /// **'المرافق والمزايا'**
  String get addAdAmenities;

  /// No description provided for @addAdAmenitiesHint.
  ///
  /// In ar, this message translates to:
  /// **'اختار كل اللي متوفر'**
  String get addAdAmenitiesHint;

  /// No description provided for @addAdAddFeature.
  ///
  /// In ar, this message translates to:
  /// **'أضف ميزة'**
  String get addAdAddFeature;

  /// No description provided for @addAdOptionHint.
  ///
  /// In ar, this message translates to:
  /// **'اكتب اسم العنصر'**
  String get addAdOptionHint;

  /// No description provided for @addAdAddAction.
  ///
  /// In ar, this message translates to:
  /// **'إضافة'**
  String get addAdAddAction;

  /// No description provided for @addAdSaleReason.
  ///
  /// In ar, this message translates to:
  /// **'سبب البيع'**
  String get addAdSaleReason;

  /// No description provided for @addAdSaleReasonQuestion.
  ///
  /// In ar, this message translates to:
  /// **'ليش بدك تبيع؟'**
  String get addAdSaleReasonQuestion;

  /// No description provided for @addAdLicenses.
  ///
  /// In ar, this message translates to:
  /// **'التراخيص'**
  String get addAdLicenses;

  /// No description provided for @addAdLicensesHint.
  ///
  /// In ar, this message translates to:
  /// **'فعّل الساري وحدد تاريخ انتهائه'**
  String get addAdLicensesHint;

  /// No description provided for @addAdLicense.
  ///
  /// In ar, this message translates to:
  /// **'{key, select, commercial_register{السجل التجاري} municipality{رخصة البلدية} civil_defense{ترخيص الدفاع المدني} other{الشهادة الصحية}}'**
  String addAdLicense(String key);

  /// No description provided for @addAdPickExpiry.
  ///
  /// In ar, this message translates to:
  /// **'اختار تاريخ الانتهاء ▾'**
  String get addAdPickExpiry;

  /// No description provided for @addAdExpiresOn.
  ///
  /// In ar, this message translates to:
  /// **'ساري لحد {date} ▾'**
  String addAdExpiresOn(String date);

  /// No description provided for @addAdNotValid.
  ///
  /// In ar, this message translates to:
  /// **'غير ساري'**
  String get addAdNotValid;

  /// No description provided for @addAdLicenseExpiry.
  ///
  /// In ar, this message translates to:
  /// **'تاريخ انتهاء الترخيص'**
  String get addAdLicenseExpiry;

  /// No description provided for @addAdQuickPick.
  ///
  /// In ar, this message translates to:
  /// **'{key, select, sixMonths{بعد 6 أشهر} year{بعد سنة} twoYears{بعد سنتين} other{بعد 3 سنين}}'**
  String addAdQuickPick(String key);

  /// No description provided for @addAdValidForMonths.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =0{الترخيص بينتهي هالشهر} =1{الترخيص ساري لمدة شهر من اليوم} =2{الترخيص ساري لمدة شهرين من اليوم} few{الترخيص ساري لمدة {count} أشهر من اليوم} other{الترخيص ساري لمدة {count} شهر من اليوم}}'**
  String addAdValidForMonths(int count);

  /// No description provided for @addAdValidForYears.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =1{الترخيص ساري لمدة سنة من اليوم} =2{الترخيص ساري لمدة سنتين من اليوم} few{الترخيص ساري لمدة {count} سنين من اليوم} other{الترخيص ساري لمدة {count} سنة من اليوم}}'**
  String addAdValidForYears(int count);

  /// No description provided for @addAdConfirmDate.
  ///
  /// In ar, this message translates to:
  /// **'تأكيد التاريخ'**
  String get addAdConfirmDate;

  /// No description provided for @addAdDocuments.
  ///
  /// In ar, this message translates to:
  /// **'المستندات'**
  String get addAdDocuments;

  /// No description provided for @addAdDocumentsHintSale.
  ///
  /// In ar, this message translates to:
  /// **'اختياري · بتزيد ثقة المشتري'**
  String get addAdDocumentsHintSale;

  /// No description provided for @addAdDocumentsHintAuction.
  ///
  /// In ar, this message translates to:
  /// **'اختياري · بتزيد ثقة المزايدين'**
  String get addAdDocumentsHintAuction;

  /// No description provided for @addAdDocumentsTitle.
  ///
  /// In ar, this message translates to:
  /// **'ارفع السجل، الرخص، عقد الإيجار'**
  String get addAdDocumentsTitle;

  /// No description provided for @addAdDocumentsSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'PDF أو صور · حتى 10MB للملف'**
  String get addAdDocumentsSubtitle;

  /// No description provided for @addAdFileTooLarge.
  ///
  /// In ar, this message translates to:
  /// **'الملف أكبر من 10MB'**
  String get addAdFileTooLarge;

  /// No description provided for @addAdMapTitle.
  ///
  /// In ar, this message translates to:
  /// **'الموقع على الخريطة'**
  String get addAdMapTitle;

  /// No description provided for @addAdMapCaptionProject.
  ///
  /// In ar, this message translates to:
  /// **'حرّك الخريطة وحدد موقع المشروع بالزبط'**
  String get addAdMapCaptionProject;

  /// No description provided for @addAdMapCaptionProperty.
  ///
  /// In ar, this message translates to:
  /// **'حرّك الخريطة وحدد موقع العقار بالزبط'**
  String get addAdMapCaptionProperty;

  /// No description provided for @addAdAuctionSettings.
  ///
  /// In ar, this message translates to:
  /// **'إعدادات السوم'**
  String get addAdAuctionSettings;

  /// No description provided for @addAdAuctionSettingsHint.
  ///
  /// In ar, this message translates to:
  /// **'بتتحدد مرة وحدة'**
  String get addAdAuctionSettingsHint;

  /// No description provided for @addAdOpeningPrice.
  ///
  /// In ar, this message translates to:
  /// **'سعر الافتتاح'**
  String get addAdOpeningPrice;

  /// No description provided for @addAdOpeningPriceHelper.
  ///
  /// In ar, this message translates to:
  /// **'أول سوم بيبدأ من هالسعر'**
  String get addAdOpeningPriceHelper;

  /// No description provided for @addAdMinIncrement.
  ///
  /// In ar, this message translates to:
  /// **'أقل زيادة'**
  String get addAdMinIncrement;

  /// No description provided for @addAdReservePrice.
  ///
  /// In ar, this message translates to:
  /// **'أقل سعر للبيع'**
  String get addAdReservePrice;

  /// No description provided for @addAdReservePriceHint.
  ///
  /// In ar, this message translates to:
  /// **'اختياري · مخفي'**
  String get addAdReservePriceHint;

  /// No description provided for @addAdAuctionDuration.
  ///
  /// In ar, this message translates to:
  /// **'مدة السوم'**
  String get addAdAuctionDuration;

  /// No description provided for @addAdDuration24h.
  ///
  /// In ar, this message translates to:
  /// **'24 ساعة'**
  String get addAdDuration24h;

  /// No description provided for @addAdDurationDays.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =1{يوم} =2{يومين} few{{count} أيام} other{{count} يوم}}'**
  String addAdDurationDays(int count);

  /// No description provided for @addAdStartsAt.
  ///
  /// In ar, this message translates to:
  /// **'بيبدأ'**
  String get addAdStartsAt;

  /// No description provided for @addAdEndsAt.
  ///
  /// In ar, this message translates to:
  /// **'بينتهي'**
  String get addAdEndsAt;

  /// No description provided for @addAdToday.
  ///
  /// In ar, this message translates to:
  /// **'اليوم'**
  String get addAdToday;

  /// No description provided for @addAdAntiSnipe.
  ///
  /// In ar, this message translates to:
  /// **'أي سوم بآخر 5 دقايق بيمدّد السوم 5 دقايق تلقائياً، عشان الكل ياخد فرصته'**
  String get addAdAntiSnipe;

  /// No description provided for @addAdAuctionEndTitle.
  ///
  /// In ar, this message translates to:
  /// **'متى بينتهي السوم؟'**
  String get addAdAuctionEndTitle;

  /// No description provided for @addAdAuctionStartTitle.
  ///
  /// In ar, this message translates to:
  /// **'متى بيبدأ السوم؟'**
  String get addAdAuctionStartTitle;

  /// No description provided for @addAdHour.
  ///
  /// In ar, this message translates to:
  /// **'ساعة'**
  String get addAdHour;

  /// No description provided for @addAdMinute.
  ///
  /// In ar, this message translates to:
  /// **'دقيقة'**
  String get addAdMinute;

  /// No description provided for @addAdAuctionLength.
  ///
  /// In ar, this message translates to:
  /// **'مدة السوم: {duration}'**
  String addAdAuctionLength(String duration);

  /// No description provided for @addAdAuctionWindow.
  ///
  /// In ar, this message translates to:
  /// **'بيبدأ {start} · بينتهي {end}'**
  String addAdAuctionWindow(String start, String end);

  /// No description provided for @addAdAuctionStartPast.
  ///
  /// In ar, this message translates to:
  /// **'البداية لازم تكون من هلأ ولقدّام'**
  String get addAdAuctionStartPast;

  /// No description provided for @addAdAuctionEndBeforeStart.
  ///
  /// In ar, this message translates to:
  /// **'النهاية لازم تكون بعد البداية'**
  String get addAdAuctionEndBeforeStart;

  /// No description provided for @addAdConfirmTime.
  ///
  /// In ar, this message translates to:
  /// **'تأكيد الموعد'**
  String get addAdConfirmTime;

  /// No description provided for @addAdPrivateBannerTitle.
  ///
  /// In ar, this message translates to:
  /// **'إعلان سرّي'**
  String get addAdPrivateBannerTitle;

  /// No description provided for @addAdPrivateBannerBody.
  ///
  /// In ar, this message translates to:
  /// **'بنعرض بس الاسم والقسم والسعر والمدينة، وباقي التفاصيل بتشاركها إنت بالشات مع المهتمين'**
  String get addAdPrivateBannerBody;

  /// No description provided for @addAdProjectData.
  ///
  /// In ar, this message translates to:
  /// **'بيانات المشروع'**
  String get addAdProjectData;

  /// No description provided for @addAdProjectName.
  ///
  /// In ar, this message translates to:
  /// **'اسم المشروع'**
  String get addAdProjectName;

  /// No description provided for @addAdCategory.
  ///
  /// In ar, this message translates to:
  /// **'القسم'**
  String get addAdCategory;

  /// No description provided for @addAdLocation.
  ///
  /// In ar, this message translates to:
  /// **'الموقع'**
  String get addAdLocation;

  /// No description provided for @addAdLocationCityOnly.
  ///
  /// In ar, this message translates to:
  /// **'بالمدينة بس · بدون عنوان دقيق'**
  String get addAdLocationCityOnly;

  /// No description provided for @addAdContact.
  ///
  /// In ar, this message translates to:
  /// **'طريقة التواصل'**
  String get addAdContact;

  /// No description provided for @addAdContactHint.
  ///
  /// In ar, this message translates to:
  /// **'اختار وحدة على الأقل'**
  String get addAdContactHint;

  /// No description provided for @addAdContactChat.
  ///
  /// In ar, this message translates to:
  /// **'شات داخل التطبيق'**
  String get addAdContactChat;

  /// No description provided for @addAdContactChatHint.
  ///
  /// In ar, this message translates to:
  /// **'بيوصلك إشعار مع كل رسالة'**
  String get addAdContactChatHint;

  /// No description provided for @addAdContactWhatsapp.
  ///
  /// In ar, this message translates to:
  /// **'واتساب'**
  String get addAdContactWhatsapp;

  /// No description provided for @addAdWhatsappNumber.
  ///
  /// In ar, this message translates to:
  /// **'رقم الواتساب'**
  String get addAdWhatsappNumber;

  /// No description provided for @addAdInvalidPhone.
  ///
  /// In ar, this message translates to:
  /// **'الرقم ناقص'**
  String get addAdInvalidPhone;

  /// No description provided for @addAdContactRequired.
  ///
  /// In ar, this message translates to:
  /// **'اختار طريقة تواصل وحدة على الأقل'**
  String get addAdContactRequired;

  /// No description provided for @addAdCoverTitle.
  ///
  /// In ar, this message translates to:
  /// **'صورة الغلاف'**
  String get addAdCoverTitle;

  /// No description provided for @addAdCoverHint.
  ///
  /// In ar, this message translates to:
  /// **'اختياري · بتظهر مموّهة'**
  String get addAdCoverHint;

  /// No description provided for @addAdCoverUpload.
  ///
  /// In ar, this message translates to:
  /// **'ارفع صورة وحدة للمشروع'**
  String get addAdCoverUpload;

  /// No description provided for @addAdCoverUploadHint.
  ///
  /// In ar, this message translates to:
  /// **'ما بتبيّن واضحة إلا للي بتوافق إنه يشوفها'**
  String get addAdCoverUploadHint;

  /// No description provided for @addAdAvailability.
  ///
  /// In ar, this message translates to:
  /// **'متى متاح؟'**
  String get addAdAvailability;

  /// No description provided for @addAdAvailableNow.
  ///
  /// In ar, this message translates to:
  /// **'{key, select, apartment{متاحة فوراً} other{متاح فوراً}}'**
  String addAdAvailableNow(String key);

  /// No description provided for @addAdAvailableFrom.
  ///
  /// In ar, this message translates to:
  /// **'من تاريخ محدد'**
  String get addAdAvailableFrom;

  /// No description provided for @addAdAvailableDate.
  ///
  /// In ar, this message translates to:
  /// **'متاح من'**
  String get addAdAvailableDate;

  /// No description provided for @addAdRentPeriods.
  ///
  /// In ar, this message translates to:
  /// **'مدد الإيجار والأسعار'**
  String get addAdRentPeriods;

  /// No description provided for @addAdRentPeriodsHint.
  ///
  /// In ar, this message translates to:
  /// **'فعّل المدد اللي بتناسبك'**
  String get addAdRentPeriodsHint;

  /// No description provided for @addAdRentPeriod.
  ///
  /// In ar, this message translates to:
  /// **'{key, select, daily{إيجار يومي} weekly{إيجار أسبوعي} monthly{إيجار شهري} other{إيجار سنوي}}'**
  String addAdRentPeriod(String key);

  /// No description provided for @addAdPeriodUnit.
  ///
  /// In ar, this message translates to:
  /// **'{key, select, daily{ليلة} weekly{أسبوع} monthly{شهر} other{سنة}}'**
  String addAdPeriodUnit(String key);

  /// No description provided for @addAdPeriodPrice.
  ///
  /// In ar, this message translates to:
  /// **'السعر لكل {unit}'**
  String addAdPeriodPrice(String unit);

  /// No description provided for @addAdPeriodRequired.
  ///
  /// In ar, this message translates to:
  /// **'فعّل مدة إيجار وحدة على الأقل'**
  String get addAdPeriodRequired;

  /// No description provided for @addAdRentTerms.
  ///
  /// In ar, this message translates to:
  /// **'شروط الإيجار'**
  String get addAdRentTerms;

  /// No description provided for @addAdContinueToReview.
  ///
  /// In ar, this message translates to:
  /// **'متابعة للمراجعة'**
  String get addAdContinueToReview;

  /// No description provided for @addAdSaveDraft.
  ///
  /// In ar, this message translates to:
  /// **'حفظ كمسودة'**
  String get addAdSaveDraft;

  /// No description provided for @addAdMissingFields.
  ///
  /// In ar, this message translates to:
  /// **'في خانات مطلوبة لسا فاضية'**
  String get addAdMissingFields;

  /// No description provided for @addAdSubmitFailed.
  ///
  /// In ar, this message translates to:
  /// **'ما زبط، جرّب كمان مرة'**
  String get addAdSubmitFailed;

  /// No description provided for @addAdSubmittedTitle.
  ///
  /// In ar, this message translates to:
  /// **'وصل إعلانك للمراجعة'**
  String get addAdSubmittedTitle;

  /// No description provided for @addAdSubmittedBody.
  ///
  /// In ar, this message translates to:
  /// **'إعلان رقم #{number} · كل إعلان بيتراجع من الإدارة وبينزل خلال 24 ساعة'**
  String addAdSubmittedBody(int number);

  /// No description provided for @addAdGoToMyAds.
  ///
  /// In ar, this message translates to:
  /// **'إعلاناتي'**
  String get addAdGoToMyAds;

  /// No description provided for @addAdDraftSaved.
  ///
  /// In ar, this message translates to:
  /// **'انحفظ الإعلان كمسودة'**
  String get addAdDraftSaved;

  /// No description provided for @addAdDraftSavedHint.
  ///
  /// In ar, this message translates to:
  /// **'بتلاقيه بإعلاناتي وبتقدر تكمّله بأي وقت'**
  String get addAdDraftSavedHint;

  /// No description provided for @addAdLoadFailed.
  ///
  /// In ar, this message translates to:
  /// **'ما قدرنا نجيب بيانات القسم'**
  String get addAdLoadFailed;

  /// No description provided for @tradeTitle.
  ///
  /// In ar, this message translates to:
  /// **'الوكالات والتوزيع'**
  String get tradeTitle;

  /// No description provided for @tradeSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'وكالات حصرية، موزعين، ومنتجات بالجملة'**
  String get tradeSubtitle;

  /// No description provided for @tradeTabAgencies.
  ///
  /// In ar, this message translates to:
  /// **'الوكالات'**
  String get tradeTabAgencies;

  /// No description provided for @tradeTabDistributors.
  ///
  /// In ar, this message translates to:
  /// **'الموزعين'**
  String get tradeTabDistributors;

  /// No description provided for @tradeTabProducts.
  ///
  /// In ar, this message translates to:
  /// **'المنتجات'**
  String get tradeTabProducts;

  /// No description provided for @tradeSearchAgencies.
  ///
  /// In ar, this message translates to:
  /// **'ابحث باسم الوكالة أو الماركة…'**
  String get tradeSearchAgencies;

  /// No description provided for @tradeSearchDistributors.
  ///
  /// In ar, this message translates to:
  /// **'ابحث باسم الموزّع أو المنطقة…'**
  String get tradeSearchDistributors;

  /// No description provided for @tradeSearchProducts.
  ///
  /// In ar, this message translates to:
  /// **'ابحث عن منتج للجملة…'**
  String get tradeSearchProducts;

  /// No description provided for @tradeAgenciesCount.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, few{وكالات متاحة} other{وكالة متاحة}}'**
  String tradeAgenciesCount(int count);

  /// No description provided for @tradeDistributorsCount.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, few{موزّعين متاحين} other{موزّع متاح}}'**
  String tradeDistributorsCount(int count);

  /// No description provided for @tradeProductsCount.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, few{منتجات متاحة} other{منتج متاح}}'**
  String tradeProductsCount(int count);

  /// No description provided for @tradeEmptyTitle.
  ///
  /// In ar, this message translates to:
  /// **'ما لقينا نتائج'**
  String get tradeEmptyTitle;

  /// No description provided for @tradeEmptyBody.
  ///
  /// In ar, this message translates to:
  /// **'جرّب كلمة تانية أو امسح الفلتر'**
  String get tradeEmptyBody;

  /// No description provided for @tradeDetails.
  ///
  /// In ar, this message translates to:
  /// **'التفاصيل'**
  String get tradeDetails;

  /// No description provided for @tradeContactAgent.
  ///
  /// In ar, this message translates to:
  /// **'تواصل مع الوكيل'**
  String get tradeContactAgent;

  /// No description provided for @tradeContactDistributor.
  ///
  /// In ar, this message translates to:
  /// **'تواصل مع الموزّع'**
  String get tradeContactDistributor;

  /// No description provided for @tradeRequestQuote.
  ///
  /// In ar, this message translates to:
  /// **'اطلب عرض سعر'**
  String get tradeRequestQuote;

  /// No description provided for @tradeChatContact.
  ///
  /// In ar, this message translates to:
  /// **'تواصل شات'**
  String get tradeChatContact;

  /// No description provided for @tradeVerified.
  ///
  /// In ar, this message translates to:
  /// **'موثّق'**
  String get tradeVerified;

  /// No description provided for @tradeNew.
  ///
  /// In ar, this message translates to:
  /// **'جديد'**
  String get tradeNew;

  /// No description provided for @tradeWholesale.
  ///
  /// In ar, this message translates to:
  /// **'جملة'**
  String get tradeWholesale;

  /// No description provided for @agencyExclusive.
  ///
  /// In ar, this message translates to:
  /// **'حصرية'**
  String get agencyExclusive;

  /// No description provided for @agencyNonExclusive.
  ///
  /// In ar, this message translates to:
  /// **'غير حصرية'**
  String get agencyNonExclusive;

  /// No description provided for @tradeCoverageArea.
  ///
  /// In ar, this message translates to:
  /// **'منطقة التغطية'**
  String get tradeCoverageArea;

  /// No description provided for @tradeAgencyType.
  ///
  /// In ar, this message translates to:
  /// **'نوع الوكالة'**
  String get tradeAgencyType;

  /// No description provided for @tradeCoverage.
  ///
  /// In ar, this message translates to:
  /// **'التغطية'**
  String get tradeCoverage;

  /// No description provided for @tradeFleet.
  ///
  /// In ar, this message translates to:
  /// **'الأسطول'**
  String get tradeFleet;

  /// No description provided for @tradeSalesPoints.
  ///
  /// In ar, this message translates to:
  /// **'نقاط البيع'**
  String get tradeSalesPoints;

  /// No description provided for @tradeFleetShort.
  ///
  /// In ar, this message translates to:
  /// **'{count} سيارة'**
  String tradeFleetShort(int count);

  /// No description provided for @tradeMinOrderShort.
  ///
  /// In ar, this message translates to:
  /// **'أقل طلب: {amount}'**
  String tradeMinOrderShort(String amount);

  /// No description provided for @tradeMinOrder.
  ///
  /// In ar, this message translates to:
  /// **'أقل طلب'**
  String get tradeMinOrder;

  /// No description provided for @tradeWholesalePrice.
  ///
  /// In ar, this message translates to:
  /// **'سعر الجملة'**
  String get tradeWholesalePrice;

  /// No description provided for @tradeShortDescription.
  ///
  /// In ar, this message translates to:
  /// **'وصف مختصر'**
  String get tradeShortDescription;

  /// No description provided for @tradeFromAdvertiser.
  ///
  /// In ar, this message translates to:
  /// **'من المعلن'**
  String get tradeFromAdvertiser;

  /// No description provided for @tradeAgencyInfo.
  ///
  /// In ar, this message translates to:
  /// **'بيانات الوكالة'**
  String get tradeAgencyInfo;

  /// No description provided for @tradeAgencyName.
  ///
  /// In ar, this message translates to:
  /// **'اسم الوكالة'**
  String get tradeAgencyName;

  /// No description provided for @tradeCompanyOwner.
  ///
  /// In ar, this message translates to:
  /// **'اسم الشركة / المالك'**
  String get tradeCompanyOwner;

  /// No description provided for @tradeAgencyCategory.
  ///
  /// In ar, this message translates to:
  /// **'قسم الوكالة'**
  String get tradeAgencyCategory;

  /// No description provided for @tradeAgencyCategoryHint.
  ///
  /// In ar, this message translates to:
  /// **'اختر قسم الوكالة اللي بتدوّر عليها'**
  String get tradeAgencyCategoryHint;

  /// No description provided for @tradeLocation.
  ///
  /// In ar, this message translates to:
  /// **'الموقع الجغرافي'**
  String get tradeLocation;

  /// No description provided for @tradeRequiredCoverage.
  ///
  /// In ar, this message translates to:
  /// **'منطقة التغطية المطلوبة'**
  String get tradeRequiredCoverage;

  /// No description provided for @tradeRequiredCapital.
  ///
  /// In ar, this message translates to:
  /// **'رأس المال المطلوب'**
  String get tradeRequiredCapital;

  /// No description provided for @tradeFrom.
  ///
  /// In ar, this message translates to:
  /// **'من {amount}'**
  String tradeFrom(String amount);

  /// No description provided for @tradeDistributorInfo.
  ///
  /// In ar, this message translates to:
  /// **'بيانات الموزّع'**
  String get tradeDistributorInfo;

  /// No description provided for @tradeDistributorName.
  ///
  /// In ar, this message translates to:
  /// **'اسم الموزّع'**
  String get tradeDistributorName;

  /// No description provided for @tradeDistributionType.
  ///
  /// In ar, this message translates to:
  /// **'نوع التوزيع'**
  String get tradeDistributionType;

  /// No description provided for @tradeDistributionCategory.
  ///
  /// In ar, this message translates to:
  /// **'قسم التوزيع'**
  String get tradeDistributionCategory;

  /// No description provided for @tradeDistributionCategoryHint.
  ///
  /// In ar, this message translates to:
  /// **'اختر قسم التوزيع اللي بتدوّر عليه'**
  String get tradeDistributionCategoryHint;

  /// No description provided for @tradeCoverageAreas.
  ///
  /// In ar, this message translates to:
  /// **'مناطق التغطية'**
  String get tradeCoverageAreas;

  /// No description provided for @tradeFleetLong.
  ///
  /// In ar, this message translates to:
  /// **'أسطول التوزيع'**
  String get tradeFleetLong;

  /// No description provided for @tradeFleetValue.
  ///
  /// In ar, this message translates to:
  /// **'{count} سيارة توزيع'**
  String tradeFleetValue(int count);

  /// No description provided for @tradeSalesPointsValue.
  ///
  /// In ar, this message translates to:
  /// **'+{count} نقطة بيع'**
  String tradeSalesPointsValue(int count);

  /// No description provided for @tradeFoundedYear.
  ///
  /// In ar, this message translates to:
  /// **'سنة التأسيس'**
  String get tradeFoundedYear;

  /// No description provided for @tradeDistributorSince.
  ///
  /// In ar, this message translates to:
  /// **'{kind, select, approved{موزّع معتمد · منذ {year}} other{موزّع · منذ {year}}}'**
  String tradeDistributorSince(String kind, String year);

  /// No description provided for @tradeProductInfo.
  ///
  /// In ar, this message translates to:
  /// **'بيانات المنتج'**
  String get tradeProductInfo;

  /// No description provided for @tradeProductName.
  ///
  /// In ar, this message translates to:
  /// **'اسم المنتج'**
  String get tradeProductName;

  /// No description provided for @tradeSupplier.
  ///
  /// In ar, this message translates to:
  /// **'المورّد / المصنع'**
  String get tradeSupplier;

  /// No description provided for @tradeProductsCategory.
  ///
  /// In ar, this message translates to:
  /// **'قسم المنتجات'**
  String get tradeProductsCategory;

  /// No description provided for @tradeProductsCategoryHint.
  ///
  /// In ar, this message translates to:
  /// **'اختر قسم المنتجات اللي بتدوّر عليها'**
  String get tradeProductsCategoryHint;

  /// No description provided for @tradePackContent.
  ///
  /// In ar, this message translates to:
  /// **'محتوى الكرتون'**
  String get tradePackContent;

  /// No description provided for @tradeMinOrderQuantity.
  ///
  /// In ar, this message translates to:
  /// **'أقل كمية للطلب'**
  String get tradeMinOrderQuantity;

  /// No description provided for @tradeDelivery.
  ///
  /// In ar, this message translates to:
  /// **'التوصيل'**
  String get tradeDelivery;

  /// No description provided for @tradePreparation.
  ///
  /// In ar, this message translates to:
  /// **'مدة التجهيز'**
  String get tradePreparation;

  /// No description provided for @tradeFilterAgencies.
  ///
  /// In ar, this message translates to:
  /// **'فلترة الوكالات'**
  String get tradeFilterAgencies;

  /// No description provided for @tradeFilterAgenciesHint.
  ///
  /// In ar, this message translates to:
  /// **'اختر الدولة والمدينة وقسم الوكالة اللي بتدوّر عليها'**
  String get tradeFilterAgenciesHint;

  /// No description provided for @tradeFilterDistributors.
  ///
  /// In ar, this message translates to:
  /// **'فلترة الموزعين'**
  String get tradeFilterDistributors;

  /// No description provided for @tradeFilterDistributorsHint.
  ///
  /// In ar, this message translates to:
  /// **'اختر الدولة والمدينة وقسم التوزيع اللي بتدوّر عليه'**
  String get tradeFilterDistributorsHint;

  /// No description provided for @tradeFilterProducts.
  ///
  /// In ar, this message translates to:
  /// **'فلترة المنتجات'**
  String get tradeFilterProducts;

  /// No description provided for @tradeFilterProductsHint.
  ///
  /// In ar, this message translates to:
  /// **'اختر الدولة والمدينة وقسم المنتجات اللي بتدوّر عليها'**
  String get tradeFilterProductsHint;

  /// No description provided for @tradeShowAgencies.
  ///
  /// In ar, this message translates to:
  /// **'عرض الوكالات'**
  String get tradeShowAgencies;

  /// No description provided for @tradeShowDistributors.
  ///
  /// In ar, this message translates to:
  /// **'عرض الموزعين'**
  String get tradeShowDistributors;

  /// No description provided for @tradeShowProducts.
  ///
  /// In ar, this message translates to:
  /// **'عرض المنتجات'**
  String get tradeShowProducts;

  /// No description provided for @tradeAllCountries.
  ///
  /// In ar, this message translates to:
  /// **'كل الدول'**
  String get tradeAllCountries;

  /// No description provided for @tradeAll.
  ///
  /// In ar, this message translates to:
  /// **'الكل'**
  String get tradeAll;

  /// No description provided for @tradeConfirmCategory.
  ///
  /// In ar, this message translates to:
  /// **'تأكيد القسم'**
  String get tradeConfirmCategory;

  /// No description provided for @tradeWhatsAppMessage.
  ///
  /// In ar, this message translates to:
  /// **'مرحبا، شفت إعلانك «{title}» على إتمام وحابب أستفسر عنه'**
  String tradeWhatsAppMessage(String title);

  /// No description provided for @tradeCategory.
  ///
  /// In ar, this message translates to:
  /// **'{key, select, restaurants_cafes{المطاعم والكافيهات} food_beverages{الأغذية والمشروبات} cosmetics_care{مستحضرات التجميل والعناية} cleaning_paper{المنظفات والورقيات} baby_products{منتجات الأطفال} medical_pharma{المستلزمات الطبية والصيدلانية} building_decor{مواد البناء والديكور} clothing_fashion{الملابس والأزياء} electronics{الإلكترونيات والأجهزة} plastic_packaging{البلاستيك والتغليف} furniture{الأثاث والمفروشات} cars_parts{السيارات وقطع الغيار} sweets_biscuits{الحلويات والبسكويت} chips_snacks{الشيبس والسناكات} dairy_chilled{الألبان والمبردات} beverages_water{المشروبات والمياه} staple_foods{المواد الغذائية الأساسية (التموينات)} frozen_meat{المجمدات واللحوم} bakery_ready{المخبوزات والمعجنات الجاهزة} perfumes_cosmetics{العطور ومستحضرات التجميل} diapers_care{الحفاضات ومنتجات العناية} shop_packaging{مواد التغليف للمحلات} coffee_tea_dates{القهوة والشاي والتمور} medical_supplies{المستلزمات الطبية} grocery_supplies{مستلزمات البقالات والسوبرماركت} car_parts_oils{قطع غيار وزيوت السيارات} phone_accessories{إكسسوارات الجوالات} light_building_tools{مواد البناء والأدوات الخفيفة} other{أخرى}}'**
  String tradeCategory(String key);

  /// No description provided for @distributionType.
  ///
  /// In ar, this message translates to:
  /// **'{key, select, exclusive{موزّع حصري} non_exclusive{موزّع غير حصري} wholesale{موزّع جملة} retail{موزّع تجزئة / تغطية مباشرة} other{موزّع}}'**
  String distributionType(String key);

  /// No description provided for @industryTitle.
  ///
  /// In ar, this message translates to:
  /// **'الصناعات والمنتجات السعودية'**
  String get industryTitle;

  /// No description provided for @industrySubtitle.
  ///
  /// In ar, this message translates to:
  /// **'مصانع ومنتجات سعودية بتورّد للكويت'**
  String get industrySubtitle;

  /// No description provided for @industrySearchHint.
  ///
  /// In ar, this message translates to:
  /// **'ابحث عن مصنع أو منتج سعودي…'**
  String get industrySearchHint;

  /// No description provided for @industryChannelTitle.
  ///
  /// In ar, this message translates to:
  /// **'من المصنع السعودي للتاجر الكويتي'**
  String get industryChannelTitle;

  /// No description provided for @industryChannelBody.
  ///
  /// In ar, this message translates to:
  /// **'تواصل مع المصنع مباشرة'**
  String get industryChannelBody;

  /// No description provided for @industryFactoriesCount.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, few{مصانع سعودية} other{مصنع سعودي}}'**
  String industryFactoriesCount(int count);

  /// No description provided for @industryEmptyTitle.
  ///
  /// In ar, this message translates to:
  /// **'ما لقينا مصانع'**
  String get industryEmptyTitle;

  /// No description provided for @industryMadeInSaudi.
  ///
  /// In ar, this message translates to:
  /// **'صنع في السعودية'**
  String get industryMadeInSaudi;

  /// No description provided for @industrySuppliesKuwait.
  ///
  /// In ar, this message translates to:
  /// **'يورّد للكويت'**
  String get industrySuppliesKuwait;

  /// No description provided for @industryFactoryLocation.
  ///
  /// In ar, this message translates to:
  /// **'مصنع · {city}'**
  String industryFactoryLocation(String city);

  /// No description provided for @industryVerifiedFactory.
  ///
  /// In ar, this message translates to:
  /// **'مصنع موثّق · {location}'**
  String industryVerifiedFactory(String location);

  /// No description provided for @industryAbout.
  ///
  /// In ar, this message translates to:
  /// **'وصف المصنع'**
  String get industryAbout;

  /// No description provided for @industryInfo.
  ///
  /// In ar, this message translates to:
  /// **'معلومات المصنع'**
  String get industryInfo;

  /// No description provided for @industryFactoryName.
  ///
  /// In ar, this message translates to:
  /// **'اسم المصنع'**
  String get industryFactoryName;

  /// No description provided for @industryTypeHint.
  ///
  /// In ar, this message translates to:
  /// **'اختر نوع الصناعة اللي بتدوّر عليها'**
  String get industryTypeHint;

  /// No description provided for @industryAll.
  ///
  /// In ar, this message translates to:
  /// **'كل الصناعات'**
  String get industryAll;

  /// No description provided for @industryConfirm.
  ///
  /// In ar, this message translates to:
  /// **'تأكيد الصناعة'**
  String get industryConfirm;

  /// No description provided for @industryPlace.
  ///
  /// In ar, this message translates to:
  /// **'مكانه'**
  String get industryPlace;

  /// No description provided for @industrySells.
  ///
  /// In ar, this message translates to:
  /// **'شو بيبيع'**
  String get industrySells;

  /// No description provided for @industryLeadTime.
  ///
  /// In ar, this message translates to:
  /// **'مدة التوريد للكويت'**
  String get industryLeadTime;

  /// No description provided for @industryFilterTitle.
  ///
  /// In ar, this message translates to:
  /// **'فلترة المصانع'**
  String get industryFilterTitle;

  /// No description provided for @industryFilterHint.
  ///
  /// In ar, this message translates to:
  /// **'اختر مدينة المصنع ونوع الصناعة اللي بتدوّر عليها'**
  String get industryFilterHint;

  /// No description provided for @industryOrigin.
  ///
  /// In ar, this message translates to:
  /// **'بلد المنشأ'**
  String get industryOrigin;

  /// No description provided for @industryOriginValue.
  ///
  /// In ar, this message translates to:
  /// **'السعودية · صناعة سعودية'**
  String get industryOriginValue;

  /// No description provided for @industryFactoryCity.
  ///
  /// In ar, this message translates to:
  /// **'مدينة المصنع'**
  String get industryFactoryCity;

  /// No description provided for @industryShowFactories.
  ///
  /// In ar, this message translates to:
  /// **'عرض المصانع'**
  String get industryShowFactories;

  /// No description provided for @industryName.
  ///
  /// In ar, this message translates to:
  /// **'{key, select, water_beverages{المياه والمشروبات} food{الصناعات الغذائية} dates{التمور ومنتجاتها} dairy{الألبان ومنتجاتها} plastic_packaging{البلاستيك والتغليف} paper_cleaning{الورقيات والمنظفات} chemicals{الصناعات الكيماوية} building_materials{مواد البناء} perfumes_cosmetics{العطور ومستحضرات التجميل} pharma{الأدوية والمستلزمات الطبية} metals{المعادن والحديد} furniture_wood{الأثاث والأخشاب} electronics{الأجهزة والإلكترونيات} textiles{الملابس والمنسوجات} agriculture{الصناعات الزراعية والأعلاف} car_parts{قطع غيار السيارات} other{أخرى}}'**
  String industryName(String key);

  /// No description provided for @homeBusinessBadge.
  ///
  /// In ar, this message translates to:
  /// **'{kind, select, agency{حساب وكالة} distributor{حساب موزّع} products{حساب منتجات} factory{حساب مصنع} other{حساب تجاري}} · {name}'**
  String homeBusinessBadge(String kind, String name);

  /// No description provided for @addAdBusinessTitle.
  ///
  /// In ar, this message translates to:
  /// **'{kind, select, agency{وكالة} distributor{موزّع} products{أضف المنتج} factory{أضف مصنعك} other{إعلان تجاري}}'**
  String addAdBusinessTitle(String kind);

  /// No description provided for @addAdBusinessTag.
  ///
  /// In ar, this message translates to:
  /// **'{kind, select, agency{عرض وكالة} distributor{عرض موزّع} products{عرض منتج} factory{عرض مصنع} other{عرض تجاري}}'**
  String addAdBusinessTag(String kind);

  /// No description provided for @addAdBusinessBody.
  ///
  /// In ar, this message translates to:
  /// **'{kind, select, agency{اعرض وكالتك وخلّي التجار المهتمين يتواصلوا معك} distributor{اعرض خدمات التوزيع تبعتك وخلّي الوكالات والمصانع يتواصلوا معك} products{اعرض منتجاتك بالجملة وخلّي التجار والموزعين يتواصلوا معك} factory{اعرض مصنعك ومنتجاتك للتجار بالكويت} other{}}'**
  String addAdBusinessBody(String kind);

  /// No description provided for @businessAdTitle.
  ///
  /// In ar, this message translates to:
  /// **'{kind, select, agency{إضافة وكالة} distributor{إضافة موزّع} products{إضافة منتج} factory{إضافة مصنع} other{إضافة إعلان}}'**
  String businessAdTitle(String kind);

  /// No description provided for @businessAdSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'{kind, select, agency{اعرض وكالتك للتجار المهتمين} distributor{اعرض خدمات التوزيع للمصانع والوكالات} products{اعرض منتجاتك بالجملة للتجار والموزعين} factory{اعرض مصنعك للتجار بالكويت} other{}}'**
  String businessAdSubtitle(String kind);

  /// No description provided for @businessAdAgencyPhoto.
  ///
  /// In ar, this message translates to:
  /// **'صورة الوكالة'**
  String get businessAdAgencyPhoto;

  /// No description provided for @businessAdAgencyPhotoHint.
  ///
  /// In ar, this message translates to:
  /// **'بتظهر ع كارد الوكالة'**
  String get businessAdAgencyPhotoHint;

  /// No description provided for @businessAdUploadAgency.
  ///
  /// In ar, this message translates to:
  /// **'ارفع صور الوكالة'**
  String get businessAdUploadAgency;

  /// No description provided for @businessAdUploadHint.
  ///
  /// In ar, this message translates to:
  /// **'لحد 6 صور · JPG أو PNG'**
  String get businessAdUploadHint;

  /// No description provided for @businessAdAgencyInfo.
  ///
  /// In ar, this message translates to:
  /// **'معلومات الوكالة'**
  String get businessAdAgencyInfo;

  /// No description provided for @businessAdAgencyNameHint.
  ///
  /// In ar, this message translates to:
  /// **'مثال: وكالة حفاضات ومناديل أطفال'**
  String get businessAdAgencyNameHint;

  /// No description provided for @businessAdCompanyName.
  ///
  /// In ar, this message translates to:
  /// **'اسم المؤسسة أو الشركة'**
  String get businessAdCompanyName;

  /// No description provided for @businessAdFromAccount.
  ///
  /// In ar, this message translates to:
  /// **'من بيانات حسابك'**
  String get businessAdFromAccount;

  /// No description provided for @businessAdAgencyDescriptionHint.
  ///
  /// In ar, this message translates to:
  /// **'مثال: حفاضات ومناديل أطفال بكل المقاسات، والمطلوب وكيل عنده مستودع ونقاط بيع.'**
  String get businessAdAgencyDescriptionHint;

  /// No description provided for @businessAdCoverageHint.
  ///
  /// In ar, this message translates to:
  /// **'مثال: منطقة الرياض'**
  String get businessAdCoverageHint;

  /// No description provided for @businessAdDistributorInfo.
  ///
  /// In ar, this message translates to:
  /// **'معلومات الموزّع'**
  String get businessAdDistributorInfo;

  /// No description provided for @businessAdDistributorNameHint.
  ///
  /// In ar, this message translates to:
  /// **'مثال: شركة الساحل للتوزيع'**
  String get businessAdDistributorNameHint;

  /// No description provided for @businessAdDescription.
  ///
  /// In ar, this message translates to:
  /// **'وصف'**
  String get businessAdDescription;

  /// No description provided for @businessAdDistributorDescriptionHint.
  ///
  /// In ar, this message translates to:
  /// **'مثال: بنوزّع مواد غذائية ومنظفات ع البقالات والسوبرماركت بالرياض والقصيم.'**
  String get businessAdDistributorDescriptionHint;

  /// No description provided for @businessAdPhoto.
  ///
  /// In ar, this message translates to:
  /// **'صورة'**
  String get businessAdPhoto;

  /// No description provided for @businessAdFleetPhotoHint.
  ///
  /// In ar, this message translates to:
  /// **'صورة الأسطول أو المستودع'**
  String get businessAdFleetPhotoHint;

  /// No description provided for @businessAdUploadDistributor.
  ///
  /// In ar, this message translates to:
  /// **'ارفع صور الموزّع'**
  String get businessAdUploadDistributor;

  /// No description provided for @businessAdDistributionData.
  ///
  /// In ar, this message translates to:
  /// **'بيانات التوزيع'**
  String get businessAdDistributionData;

  /// No description provided for @businessAdSector.
  ///
  /// In ar, this message translates to:
  /// **'القطاع'**
  String get businessAdSector;

  /// No description provided for @businessAdLocationCoverage.
  ///
  /// In ar, this message translates to:
  /// **'الموقع والتغطية'**
  String get businessAdLocationCoverage;

  /// No description provided for @businessAdRegionsHelper.
  ///
  /// In ar, this message translates to:
  /// **'بتقدر تختار أكثر من منطقة'**
  String get businessAdRegionsHelper;

  /// No description provided for @businessAdFleetCount.
  ///
  /// In ar, this message translates to:
  /// **'عدد أسطول التوزيع'**
  String get businessAdFleetCount;

  /// No description provided for @businessAdSalesPointsCount.
  ///
  /// In ar, this message translates to:
  /// **'عدد نقاط البيع'**
  String get businessAdSalesPointsCount;

  /// No description provided for @businessAdCarUnit.
  ///
  /// In ar, this message translates to:
  /// **'سيارة'**
  String get businessAdCarUnit;

  /// No description provided for @businessAdPointUnit.
  ///
  /// In ar, this message translates to:
  /// **'نقطة'**
  String get businessAdPointUnit;

  /// No description provided for @businessAdTypeRequired.
  ///
  /// In ar, this message translates to:
  /// **'اختر نوع التوزيع'**
  String get businessAdTypeRequired;

  /// No description provided for @businessAdFactoryNameHint.
  ///
  /// In ar, this message translates to:
  /// **'مثال: مصنع مياه نبع الجنوب'**
  String get businessAdFactoryNameHint;

  /// No description provided for @businessAdSellsHint.
  ///
  /// In ar, this message translates to:
  /// **'مثال: مياه شرب معبأة، مياه قلوية، جالونات مياه'**
  String get businessAdSellsHint;

  /// No description provided for @businessAdFactoryPhoto.
  ///
  /// In ar, this message translates to:
  /// **'صورة المصنع'**
  String get businessAdFactoryPhoto;

  /// No description provided for @businessAdFactoryPhotoHint.
  ///
  /// In ar, this message translates to:
  /// **'بتظهر ع كارد المصنع'**
  String get businessAdFactoryPhotoHint;

  /// No description provided for @businessAdUploadFactory.
  ///
  /// In ar, this message translates to:
  /// **'ارفع صور المصنع والمنتجات'**
  String get businessAdUploadFactory;

  /// No description provided for @businessAdSupplyKuwait.
  ///
  /// In ar, this message translates to:
  /// **'التوريد للكويت'**
  String get businessAdSupplyKuwait;

  /// No description provided for @businessAdFactoryDescriptionHint.
  ///
  /// In ar, this message translates to:
  /// **'مثال: مصنع مياه معبأة بأبها، بننتج مياه شرب ومياه قلوية وجالونات بكل الأحجام.'**
  String get businessAdFactoryDescriptionHint;

  /// No description provided for @dealsBusinessTab.
  ///
  /// In ar, this message translates to:
  /// **'{kind, select, agency{إعلانات الوكالة} distributor{إعلانات الموزّع} products{إعلانات الموزّع} factory{إعلانات المصنع} other{إعلاناتي التجارية}}'**
  String dealsBusinessTab(String kind);

  /// No description provided for @businessAdsFilter.
  ///
  /// In ar, this message translates to:
  /// **'{status, select, active{نشطة} other{موقوفة}} ({count})'**
  String businessAdsFilter(String status, int count);

  /// No description provided for @businessAdDistributionShort.
  ///
  /// In ar, this message translates to:
  /// **'{key, select, exclusive{موزّع حصري} non_exclusive{موزّع غير حصري} wholesale{موزّع جملة} retail{موزّع تجزئة} other{موزّع}}'**
  String businessAdDistributionShort(String key);

  /// No description provided for @businessAdStatViews.
  ///
  /// In ar, this message translates to:
  /// **'مشاهدة'**
  String get businessAdStatViews;

  /// No description provided for @businessAdStatChats.
  ///
  /// In ar, this message translates to:
  /// **'محادثة'**
  String get businessAdStatChats;

  /// No description provided for @businessAdStatSaves.
  ///
  /// In ar, this message translates to:
  /// **'حفظ'**
  String get businessAdStatSaves;

  /// No description provided for @businessAdDetails.
  ///
  /// In ar, this message translates to:
  /// **'تفاصيل الإعلان'**
  String get businessAdDetails;

  /// No description provided for @businessAdLiveTitle.
  ///
  /// In ar, this message translates to:
  /// **'الإعلان نشط'**
  String get businessAdLiveTitle;

  /// No description provided for @businessAdPausedTitle.
  ///
  /// In ar, this message translates to:
  /// **'الإعلان موقف مؤقت'**
  String get businessAdPausedTitle;

  /// No description provided for @businessAdVisibleBody.
  ///
  /// In ar, this message translates to:
  /// **'{kind, select, agency{ظاهر للتجار بقسم الوكالات} distributor{ظاهر للمصانع والوكالات بقسم الموزعين} products{ظاهر للمصانع والوكالات بقسم الموزعين} factory{ظاهر للتجار بالكويت بقسم الصناعات السعودية} other{ظاهر للتجار}} · {posted}'**
  String businessAdVisibleBody(String kind, String posted);

  /// No description provided for @businessAdPostedDays.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =0{منشور اليوم} =1{منشور من يوم} =2{منشور من يومين} few{منشور من {count} أيام} other{منشور من {count} يوم}}'**
  String businessAdPostedDays(int count);

  /// No description provided for @businessAdEdit.
  ///
  /// In ar, this message translates to:
  /// **'تعديل الإعلان'**
  String get businessAdEdit;

  /// No description provided for @businessAdPause.
  ///
  /// In ar, this message translates to:
  /// **'توقيف'**
  String get businessAdPause;

  /// No description provided for @businessAdActivate.
  ///
  /// In ar, this message translates to:
  /// **'تفعيل'**
  String get businessAdActivate;

  /// No description provided for @welcomeAgencies.
  ///
  /// In ar, this message translates to:
  /// **'الوكلاء والموزعين والمنتجات'**
  String get welcomeAgencies;

  /// No description provided for @welcomeSaudiIndustries.
  ///
  /// In ar, this message translates to:
  /// **'الصناعات السعودية'**
  String get welcomeSaudiIndustries;

  /// No description provided for @homeAccountBadge.
  ///
  /// In ar, this message translates to:
  /// **'حساب {type}'**
  String homeAccountBadge(String type);

  /// No description provided for @homeGuestBadge.
  ///
  /// In ar, this message translates to:
  /// **'تتصفّح كزائر'**
  String get homeGuestBadge;

  /// No description provided for @searchFilterTitle.
  ///
  /// In ar, this message translates to:
  /// **'البحث والفلتر'**
  String get searchFilterTitle;

  /// No description provided for @searchFilterSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'اكتب وش تدوّر عليه وحدّد الفلاتر اللي تناسبك'**
  String get searchFilterSubtitle;

  /// No description provided for @allListingsSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'كل الإعلانات بكل الأقسام بمكان واحد'**
  String get allListingsSubtitle;

  /// No description provided for @registerPhoneSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'رقم جوالك بس، وبنبعتلك رمز تحقق تفعّل فيه حسابك'**
  String get registerPhoneSubtitle;

  /// No description provided for @registerSuccessPhoneBody.
  ///
  /// In ar, this message translates to:
  /// **'أهلاً فيك! تصفّح كل الفرص هلأ، ولما بدك توثّق حسابك بنطلب منك باقي بياناتك.'**
  String get registerSuccessPhoneBody;

  /// No description provided for @otpStepPhone.
  ///
  /// In ar, this message translates to:
  /// **'1 · رقم الجوال'**
  String get otpStepPhone;

  /// No description provided for @businessProfileSent.
  ///
  /// In ar, this message translates to:
  /// **'انحفظت بيانات حسابك التجاري وبعتناها للمراجعة'**
  String get businessProfileSent;

  /// No description provided for @stepProfileTitle.
  ///
  /// In ar, this message translates to:
  /// **'بيانات الحساب'**
  String get stepProfileTitle;

  /// No description provided for @stepProfileBody.
  ///
  /// In ar, this message translates to:
  /// **'اسمك، صورتك، مدينتك ونبذة عنك'**
  String get stepProfileBody;

  /// No description provided for @stepBusinessProfileBody.
  ///
  /// In ar, this message translates to:
  /// **'بيانات المسؤول والشركة والسجل التجاري'**
  String get stepBusinessProfileBody;

  /// No description provided for @saveAndContinue.
  ///
  /// In ar, this message translates to:
  /// **'حفظ ومتابعة'**
  String get saveAndContinue;

  /// No description provided for @profileDetailsSavedBody.
  ///
  /// In ar, this message translates to:
  /// **'خلصت خطوة بيانات الحساب، كمّل باقي خطوات التوثيق'**
  String get profileDetailsSavedBody;

  /// No description provided for @profileDetailsNote.
  ///
  /// In ar, this message translates to:
  /// **'هاي البيانات بتظهر بصفحتك كمعلن وبتزيد ثقة الناس فيك'**
  String get profileDetailsNote;

  /// No description provided for @advertiserNameTitle.
  ///
  /// In ar, this message translates to:
  /// **'شو اسمك؟'**
  String get advertiserNameTitle;

  /// No description provided for @advertiserNameSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'قبل ما تنشر إعلانك بنحتاج اسمك بس'**
  String get advertiserNameSubtitle;

  /// No description provided for @advertiserNameHelper.
  ///
  /// In ar, this message translates to:
  /// **'بيظهر على إعلاناتك كاسم المعلن'**
  String get advertiserNameHelper;

  /// No description provided for @addAdSubcategoryTitle.
  ///
  /// In ar, this message translates to:
  /// **'داخل قسم «{name}»'**
  String addAdSubcategoryTitle(String name);

  /// No description provided for @addAdSubcategoryAll.
  ///
  /// In ar, this message translates to:
  /// **'كل {name}'**
  String addAdSubcategoryAll(String name);

  /// No description provided for @accountNoName.
  ///
  /// In ar, this message translates to:
  /// **'مستخدم إتمام'**
  String get accountNoName;

  /// No description provided for @errorFallbackTitle.
  ///
  /// In ar, this message translates to:
  /// **'صار خلل بسيط بعرض الصفحة'**
  String get errorFallbackTitle;

  /// No description provided for @errorFallbackAction.
  ///
  /// In ar, this message translates to:
  /// **'رجوع للرئيسية'**
  String get errorFallbackAction;

  /// No description provided for @categoryCarsHint.
  ///
  /// In ar, this message translates to:
  /// **'سيارات ولوحات مميزة'**
  String get categoryCarsHint;

  /// No description provided for @categoryElectronicsHint.
  ///
  /// In ar, this message translates to:
  /// **'جوالات، لابتوبات، أجهزة'**
  String get categoryElectronicsHint;

  /// No description provided for @categoryAnimalsHint.
  ///
  /// In ar, this message translates to:
  /// **'خيل، إبل، طيور'**
  String get categoryAnimalsHint;

  /// No description provided for @motivationalTitle.
  ///
  /// In ar, this message translates to:
  /// **'إتمام 💜'**
  String get motivationalTitle;

  /// No description provided for @motivationalChannelName.
  ///
  /// In ar, this message translates to:
  /// **'رسائل تحفيزية من إتمام'**
  String get motivationalChannelName;

  /// No description provided for @motivationalChannelDescription.
  ///
  /// In ar, this message translates to:
  /// **'رسالة تحفيزية من منصة إتمام كل 10 دقائق'**
  String get motivationalChannelDescription;

  /// No description provided for @motivationalMessage1.
  ///
  /// In ar, this message translates to:
  /// **'فرصتك الجاية ممكن تكون بإعلان واحد! أضف إعلانك الحين 🚀'**
  String get motivationalMessage1;

  /// No description provided for @motivationalMessage2.
  ///
  /// In ar, this message translates to:
  /// **'في مشاريع جديدة نزلت على إتمام، شوفها قبل غيرك 👀'**
  String get motivationalMessage2;

  /// No description provided for @motivationalMessage3.
  ///
  /// In ar, this message translates to:
  /// **'السوم شغّال! زايد على المشروع اللي عاجبك وخلّيه إلك 🔨'**
  String get motivationalMessage3;

  /// No description provided for @motivationalMessage4.
  ///
  /// In ar, this message translates to:
  /// **'كل صفقة كبيرة بلّشت بخطوة صغيرة. خطوتك اليوم على إتمام ✨'**
  String get motivationalMessage4;

  /// No description provided for @motivationalMessage5.
  ///
  /// In ar, this message translates to:
  /// **'وثّق حسابك وخلّي البائعين والمشترين يثقوا فيك أكتر ✅'**
  String get motivationalMessage5;

  /// No description provided for @motivationalMessage6.
  ///
  /// In ar, this message translates to:
  /// **'عندك مشروع بدك تبيعه؟ آلاف المستثمرين بيدوّروا عليه 💼'**
  String get motivationalMessage6;

  /// No description provided for @motivationalMessage7.
  ///
  /// In ar, this message translates to:
  /// **'سيارات ولوحات مميزة وإلكترونيات جديدة بانتظارك على إتمام 🚗'**
  String get motivationalMessage7;

  /// No description provided for @motivationalMessage8.
  ///
  /// In ar, this message translates to:
  /// **'لا تفوّت الفرصة! في سومات قربت تخلص اليوم ⏳'**
  String get motivationalMessage8;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
