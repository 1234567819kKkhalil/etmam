abstract final class AppRoutes {
  static const String splash = '/';
  static const String welcome = '/welcome';
  static const String login = '/login';
  // ---------- تابات البوتم نفيجيشن ----------
  static const String home = '/home';
  static const String deals = '/deals';
  static const String messages = '/messages';
  static const String profile = '/profile';

  // ---------- من الرئيسية ----------
  static const String search = '/search';
  static const String notifications = '/notifications';

  /// كل المشاريع (مع فلتر النوع): /listings?kind=rent
  static const String listings = '/listings';
  static const String auctions = '/auctions';

  /// مشاريع البيع والتقبيل (SP01).
  static const String projects = '/projects';

  /// فلتر المشاريع (SP02) بشاشة كاملة: الفلتر الحالي بينبعت كـ extra وبيرجع الجديد.
  static const String projectsFilter = '/projects-filter';

  /// تفاصيل مشروع: /project/:id (المشروع من الكرت بينبعت كـ extra).
  static const String project = '/project';

  /// المشاريع الخاصة (PV01) وتفاصيلها: /private-project/:id
  static const String privateProjects = '/private-projects';
  static const String privateProject = '/private-project';

  /// تم البيع (SO01) وتفاصيله: /sold-project/:id
  static const String soldProjects = '/sold-projects';
  static const String soldProject = '/sold-project';

  /// الإيجار (RL01) وفلتره (RL02) وتفاصيله: /rental/:id
  static const String rentals = '/rentals';
  static const String rentalsFilter = '/rentals-filter';
  static const String rental = '/rental';

  /// التمويل والحلول المالية.
  static const String financing = '/financing';

  /// ملف ممول (فرد أو شركة): /financier/:id
  static const String financier = '/financier';

  /// الوكالات والتوزيع (VD01): تبويبات الوكالات والموزعين والمنتجات.
  static const String agencies = '/agencies';

  /// تفاصيل وكالة / موزّع / منتج جملة: /agency/:id، /distributor/:id، /wholesale-product/:id
  static const String agency = '/agency';
  static const String distributor = '/distributor';
  static const String wholesaleProduct = '/wholesale-product';

  /// الصناعات والمنتجات السعودية (SI01) وتفاصيل مصنع: /saudi-factory/:id
  static const String saudiIndustries = '/saudi-industries';
  static const String saudiFactory = '/saudi-factory';

  /// بروفايل البائع (SP01): /seller/:id، وكل إعلاناته (SP02): /seller/:id/listings?kind=sold
  static const String seller = '/seller';

  /// المتابَعين (FO01–FO04).
  static const String following = '/following';

  /// محادثة مع مستخدم (CH03): /chat/:userId (والإعلان اللي فتحها كـ extra)، وصورها وروابطها: /chat/:userId/media
  static const String chat = '/chat';

  // ---------- صفقاتي (DL01–DL04) ----------
  /// تفاصيل سومي (DL01-5): /my-bid/:auctionId
  static const String myBid = '/my-bid';

  /// السومات اللي وصلت على مزادي (DL02C): /auction-bids/:auctionId
  static const String auctionBidsBase = '/auction-bids';

  /// «مبروك! قبلت السوم» (DL02C-2) — AcceptedBid كـ extra.
  static const String acceptedBid = '/accepted-bid';

  /// صفحة إعلاني (DL03-6 ← DL03-13): /my-ad/:id — MyAd كـ extra.
  static const String myAdBase = '/my-ad';

  /// مشروعي بالسوم (DL02E): /my-auction/:id
  static const String myAuctionBase = '/my-auction';
  // ---------- الإعدادات · حسابي (ST02–ST19) ----------
  static const String settings = '/settings';

  /// ST02 (MyAccount كـ extra).
  static const String personalInfo = '/settings/personal';

  /// ST03 (MyAccount كـ extra).
  static const String changePhone = '/settings/phone';
  static const String security = '/settings/security';

  /// ST05 (AccountVerification كـ extra) وخطواته.
  static const String verification = '/settings/verification';

  /// ST05-0 · بيانات الحساب (اللي كانت بالتسجيل): للفرد، وللحساب التجاري: /settings/verification/business?kind=agency
  static const String verificationProfile = '/settings/verification/profile';
  static const String verificationBusiness = '/settings/verification/business';
  static const String identityUpload = '/settings/verification/identity';
  static const String selfie = '/settings/verification/selfie';
  static const String verificationSent = '/settings/verification/sent';
  static const String notificationSettings = '/settings/notifications';
  static const String mutedSellers = '/settings/notifications/muted';
  static const String languageSettings = '/settings/language';
  static const String countrySettings = '/settings/country';
  static const String appearanceSettings = '/settings/appearance';
  static const String helpCenter = '/help';
  static const String contactUs = '/contact';
  static const String legalTerms = '/legal/terms';
  static const String legalPrivacy = '/legal/privacy';

  /// بلاغاتي (ST18) وتفاصيله: /my-reports/:id
  static const String myReports = '/my-reports';
  static const String addListing = '/add-listing';

  /// اختيار القسم (AD03 / AS01 / AP01): نوع الإعلان كـ extra.
  static const String addListingCategory = '/add-listing/category';

  /// نوع العقار بالإيجار (AR01).
  static const String addListingRentType = '/add-listing/rent-type';

  /// إعلان الحساب التجاري (AD-AG / AD-DS / AD-PR / AD-FC): `BusinessKind` كـ extra.
  static const String addBusinessListing = '/add-listing/business';

  /// إعلان الحساب التجاري بـ «صفقاتي» (DL00-1): /my-business-ad/:id، والإعلان كـ extra.
  static const String myBusinessAdBase = '/my-business-ad';

  /// بيانات الإعلان (AD-BS / AS / AP / AR): `AdTarget` كـ extra.
  static const String addListingForm = '/add-listing/form';

  /// عارض القصص (القصص ورقم أول وحدة بتنبعت كـ extra).
  static const String stories = '/stories';

  /// إضافة قصة (الصورة الأولى بتنبعت كـ extra).
  static const String addStory = '/add-story';

  /// [kind] = ListingKind.apiValue
  static String listingsFor({String? kind}) =>
      kind == null ? listings : Uri(path: listings, queryParameters: {'kind': kind}).toString();

  static String auctionDetails(String id) => '$auctions/$id';

  static String financierProfile(String id) => '$financier/$id';

  static String agencyDetails(String id) => '$agency/$id';

  static String distributorDetails(String id) => '$distributor/$id';

  static String wholesaleProductDetails(String id) => '$wholesaleProduct/$id';

  static String saudiFactoryDetails(String id) => '$saudiFactory/$id';

  static String projectDetails(String id) => '$project/$id';

  static String rentalDetails(String id) => '$rental/$id';

  static String privateProjectDetails(String id) => '$privateProject/$id';

  static String soldProjectDetails(String id) => '$soldProject/$id';

  static String chatWith(String userId) => '$chat/$userId';

  static String reportDetails(String id) => '$myReports/$id';

  static String myBidDetails(String auctionId) => '$myBid/$auctionId';

  static String auctionBids(String auctionId) => '$auctionBidsBase/$auctionId';

  static String myAd(String id) => '$myAdBase/$id';

  static String myBusinessAd(String id) => '$myBusinessAdBase/$id';

  static String myAuction(String id) => '$myAuctionBase/$id';

  static String chatMedia(String userId) => '$chat/$userId/media';

  static String sellerProfile(String id) => '$seller/$id';

  /// [kind] = ListingKind.apiValue (null = الكل).
  static String sellerListings(String id, {String? kind}) => kind == null
      ? '$seller/$id/listings'
      : Uri(path: '$seller/$id/listings', queryParameters: {'kind': kind}).toString();

  // ---------- إنشاء الحساب ----------
  static const String accountType = '/account-type';

  /// أي نوع حساب برقم الجوال بس: /register?type=seller_buyer، /register?type=business&kind=agency
  static const String register = '/register';
  static const String verifyOtp = '/verify-otp';

  /// «تم إنشاء حسابك» / «شكراً لانضمامك» (النصوص بتنبعت كـ extra).
  static const String accountReady = '/account-ready';

  /// نسيت كلمة المرور (رقم الجوال ← الرمز ← كلمة جديدة).
  static const String forgotPassword = '/forgot-password';

  /// [accountType] = AccountType.apiValue، و[kind] = BusinessKind.apiValue للحسابات التجارية.
  static String registerFor(String accountType, {String? kind}) =>
      Uri(path: register, queryParameters: {'type': accountType, 'kind': ?kind}).toString();

  /// [kind] = BusinessKind.apiValue
  static String verificationBusinessFor(String kind) =>
      Uri(path: verificationBusiness, queryParameters: {'kind': kind}).toString();

  /// الشاشات اللي الزائر ما بيقدر يفوتها بدون تسجيل دخول (وكل اللي تحتها، مثل /profile/edit).
  /// زيد هون أي شاشة جديدة بتحتاج حساب.
  static const Set<String> protected = {
    profile,
    deals,
    messages,
    notifications,
    addListing,
    addStory,
    chat,
    following,
    myBid,
    auctionBidsBase,
    acceptedBid,
    myAdBase,
    myBusinessAdBase,
    myAuctionBase,
    settings,
    myReports,
  };

  static bool isProtected(String location) =>
      protected.any((path) => location == path || location.startsWith('$path/'));
}
