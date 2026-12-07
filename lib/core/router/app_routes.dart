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

  /// بروفايل البائع (SP01): /seller/:id، وكل إعلاناته (SP02): /seller/:id/listings?kind=sold
  static const String seller = '/seller';

  /// محادثة مع مستخدم (CH03): /chat/:userId (والإعلان اللي فتحها كـ extra)، وصورها وروابطها: /chat/:userId/media
  static const String chat = '/chat';
  static const String addListing = '/add-listing';

  /// عارض القصص (القصص ورقم أول وحدة بتنبعت كـ extra).
  static const String stories = '/stories';

  /// إضافة قصة (الصورة الأولى بتنبعت كـ extra).
  static const String addStory = '/add-story';

  /// [kind] = ListingKind.apiValue
  static String listingsFor({String? kind}) =>
      kind == null ? listings : Uri(path: listings, queryParameters: {'kind': kind}).toString();

  static String listingDetails(String id) => '$listings/$id';

  static String auctionDetails(String id) => '$auctions/$id';

  static String financierProfile(String id) => '$financier/$id';

  static String projectDetails(String id) => '$project/$id';

  static String rentalDetails(String id) => '$rental/$id';

  static String privateProjectDetails(String id) => '$privateProject/$id';

  static String soldProjectDetails(String id) => '$soldProject/$id';

  static String chatWith(String userId) => '$chat/$userId';

  static String chatMedia(String userId) => '$chat/$userId/media';

  static String sellerProfile(String id) => '$seller/$id';

  /// [kind] = ListingKind.apiValue (null = الكل).
  static String sellerListings(String id, {String? kind}) => kind == null
      ? '$seller/$id/listings'
      : Uri(path: '$seller/$id/listings', queryParameters: {'kind': kind}).toString();

  // ---------- إنشاء الحساب ----------
  static const String accountType = '/account-type';

  /// بائع / مشتري أو تمويل مالي: /register?type=seller_buyer
  static const String register = '/register';

  /// وكالة / موزّع / منتجات / مصنع: /register-business?kind=agency
  static const String registerBusiness = '/register-business';
  static const String verifyOtp = '/verify-otp';

  /// «تم إنشاء حسابك» / «شكراً لانضمامك» (النصوص بتنبعت كـ extra).
  static const String accountReady = '/account-ready';

  /// نسيت كلمة المرور (رقم الجوال ← الرمز ← كلمة جديدة).
  static const String forgotPassword = '/forgot-password';

  /// [accountType] = AccountType.apiValue
  static String registerFor(String accountType) =>
      Uri(path: register, queryParameters: {'type': accountType}).toString();

  /// [kind] = BusinessKind.apiValue
  static String registerBusinessFor(String kind) =>
      Uri(path: registerBusiness, queryParameters: {'kind': kind}).toString();

  /// الشاشات اللي الزائر ما بيقدر يفوتها بدون تسجيل دخول (وكل اللي تحتها، مثل /profile/edit).
  /// زيد هون أي شاشة جديدة بتحتاج حساب.
  static const Set<String> protected = {profile, deals, messages, notifications, addListing, addStory, chat};

  static bool isProtected(String location) =>
      protected.any((path) => location == path || location.startsWith('$path/'));
}
