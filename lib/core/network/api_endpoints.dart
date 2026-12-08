import 'package:etmam/core/config/env.dart';

/// كل روابط الـ API بمكان واحد.
abstract final class ApiEndpoints {
  /// الرابط بييجي من Env (بيتغيّر حسب dev / prod).
  static const String baseUrl = Env.apiBaseUrl;

  // Auth
  static const String login = '/auth/login';
  static const String register = '/auth/register';
  static const String registerBusiness = '/auth/register/business';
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

  /// POST = متابعة، DELETE = إلغاء المتابعة.
  static String sellerFollow(String id) => '/sellers/$id/follow';
  static String sellerReport(String id) => '/sellers/$id/report';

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
}
