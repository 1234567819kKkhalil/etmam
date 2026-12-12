import 'package:etmam/core/config/env.dart';

/// كل روابط الـ API بمكان واحد.
abstract final class ApiEndpoints {
  /// الرابط بييجي من Env (بيتغيّر حسب dev / prod).
  static const String baseUrl = Env.apiBaseUrl;

  // Auth
  /// POST {phone} ← رمز تحقق (الدخول برقم الجوال بس).
  static const String login = '/auth/login';

  /// POST {account_type, business_kind?, phone, country_code} ← رمز تحقق.
  static const String register = '/auth/register';
  static const String verifyOtp = '/auth/otp/verify';
  static const String resendOtp = '/auth/otp/resend';
  static const String forgotPassword = '/auth/forgot-password';
  static const String verifyResetCode = '/auth/forgot-password/verify';
  static const String resetPassword = '/auth/reset-password';

  // Home
  static const String home = '/home';
  static const String listings = '/listings';
  static const String myListings = '/me/listings';
  static const String stories = '/stories';

  // Financing
  static const String financiers = '/financiers';
  static String financier(String id) => '/financiers/$id';

  // الوكالات والتوزيع (VD01–VD03)
  static const String agencies = '/agencies';
  static String agency(String id) => '/agencies/$id';
  static const String distributors = '/distributors';
  static String distributor(String id) => '/distributors/$id';
  static const String wholesaleProducts = '/wholesale-products';
  static String wholesaleProduct(String id) => '/wholesale-products/$id';

  // الصناعات والمنتجات السعودية (SI01–SI02)
  static const String saudiFactories = '/saudi-factories';
  static String saudiFactory(String id) => '/saudi-factories/$id';

  // Projects
  static const String projects = '/projects';
  static String projectDetails(String id) => '/projects/$id';
  static String projectFavorite(String id) => '/projects/$id/favorite';
  static String projectReport(String id) => '/projects/$id/report';
  static const String privateProjects = '/private-projects';
  static const String soldProjects = '/sold-projects';

  // Rentals
  static const String rentals = '/rentals';
  static String rental(String id) => '/rentals/$id';
  static String rentalFavorite(String id) => '/rentals/$id/favorite';
  static String rentalReport(String id) => '/rentals/$id/report';

  // Auctions
  static const String auctions = '/auctions';
  static String auctionDetails(String id) => '/auctions/$id';
  static String placeBid(String id) => '/auctions/$id/bids';
  static String auctionFavorite(String id) => '/auctions/$id/favorite';
  static String auctionReport(String id) => '/auctions/$id/report';

  // Sellers (بروفايل البائع)
  static String seller(String id) => '/sellers/$id';
  static String sellerListings(String id) => '/sellers/$id/listings';

  /// GET = قائمة التقييمات، POST = تقييم جديد.
  static String sellerReviews(String id) => '/sellers/$id/reviews';

  /// POST = متابعة، DELETE = إلغاء المتابعة، PATCH {notify} = تشغيل/إيقاف إشعاراته.
  static String sellerFollow(String id) => '/sellers/$id/follow';

  static String sellerReport(String id) => '/sellers/$id/report';

  /// FO01 · المتابَعين: GET ?sort=newest|has_new|top_rated&q=
  static const String myFollowing = '/me/following';

  // Chat (الرسائل)
  /// GET = قائمة المحادثات، POST = فتح محادثة مع مستخدم (عن إعلان اختياري).
  static const String chats = '/chats';
  static String chat(String id) => '/chats/$id';

  /// GET = الرسائل، POST = رسالة جديدة.
  static String chatMessages(String id) => '/chats/$id/messages';
  static String chatRead(String id) => '/chats/$id/read';

  /// POST = تفعيل، DELETE = إلغاء (تثبيت، أرشفة، كتم).
  static String chatPin(String id) => '/chats/$id/pin';
  static String chatArchive(String id) => '/chats/$id/archive';
  static String chatMute(String id) => '/chats/$id/mute';
  static String chatMedia(String id) => '/chats/$id/media';
  static String blockUser(String userId) => '/users/$userId/block';

  // ---------- الإشعارات (NT01–NT02) ----------
  /// GET ?category=auction → {data: [...], unread_counts: {all: 5, auction: 3, ...}}
  static const String notifications = '/notifications';
  static String notificationRead(String id) => '/notifications/$id/read';
  static const String notificationsReadAll = '/notifications/read-all';

  // ---------- صفقاتي (DL01–DL04) ----------
  static const String dealsSummary = '/me/deals/summary';

  /// مساوماتي: GET ?phase=live|ended
  static const String myBids = '/me/bids';
  static String myBid(String auctionId) => '/me/bids/$auctionId';

  /// طلبات المساومة (مزاداتي): GET ?phase=live|ended
  static const String myAuctions = '/me/auctions';
  static String myAuctionBids(String id) => '/me/auctions/$id/bids';

  /// POST {bid_id}
  static String acceptBid(String id) => '/me/auctions/$id/accept';

  /// POST {ends_at}
  static String extendAuction(String id) => '/me/auctions/$id/extend';
  static String endAuction(String id) => '/me/auctions/$id/end';

  /// إعلاناتي: GET ?status=active|paused|review|closed، PATCH {paused | closed}، DELETE.
  static const String myAds = '/me/ads';
  static String myAd(String id) => '/me/ads/$id';
  static String republishAd(String id) => '/me/ads/$id/republish';

  /// إضافة إعلان: POST [myAds] (multipart)، والمسودات POST [adDrafts].
  /// خانات القسم وأمثلته (AD-BS / AS / AP) ونوع العقار (AR).
  static String adCategorySpec(String category) => '/ads/form/categories/$category';
  static String adRentSpec(String type) => '/ads/form/rent/$type';
  static const String adDrafts = '/me/ads/drafts';

  /// إعلانات الحساب التجاري (DL00): GET ?status=active|paused، POST (multipart) = إضافة،
  /// PATCH {paused}، DELETE. المسودات POST [businessAdDrafts].
  static const String myBusinessAds = '/me/business-ads';
  static String myBusinessAd(String id) => '/me/business-ads/$id';
  static const String businessAdDrafts = '/me/business-ads/drafts';

  // ---------- الإعدادات · حسابي (ST01–ST19) ----------
  /// GET = حسابي مع الأرقام، POST (multipart) = تعديل البيانات (ST02).
  static const String me = '/me';

  /// POST {phone} → challenge، وبعدها POST {challenge_id, code}.
  static const String mePhone = '/me/phone';
  static const String mePhoneConfirm = '/me/phone/confirm';

  /// POST {current_password, password}
  static const String mePassword = '/me/password';

  /// GET = الحماية والأجهزة، PATCH {two_factor | biometric}.
  static const String meSecurity = '/me/security';
  static String meDevice(String id) => '/me/devices/$id';

  /// POST multipart: الهوية بالوجهين، أو السيلفي.
  static const String meVerificationIdentity = '/me/verification/identity';
  static const String meVerificationSelfie = '/me/verification/selfie';

  /// بيانات التسجيل اللي انتقلت للتوثيق: الفرد (الاسم، الدولة، المدينة، النبذة، الصورة)
  /// والحساب التجاري (الشخص المسؤول، الشركة، القدرة التشغيلية، السجل التجاري).
  static const String meVerificationProfile = '/me/verification/profile';
  static const String meVerificationBusiness = '/me/verification/business';

  /// PATCH {name}: الاسم لحاله (بينطلب أول ما يضيف إعلان إذا ما كان معبّى).
  static const String meName = '/me/name';

  /// GET / PATCH {key: bool}
  static const String meNotificationSettings = '/me/notification-settings';

  /// DELETE {reason}
  static const String meDelete = '/me';
  static const String logout = '/auth/logout';

  static const String faq = '/support/faq';
  static const String supportContact = '/support/contact';

  /// /legal/terms أو /legal/privacy
  static String legal(String type) => '/legal/$type';

  /// بلاغاتي (ST18 / ST19)، و POST {helpful} للتقييم.
  static const String myReports = '/me/reports';
  static String myReport(String id) => '/me/reports/$id';
  static String rateReportReply(String id) => '/me/reports/$id/rate';
}
