import 'package:equatable/equatable.dart';
import 'package:etmam/features/home/domain/entities/listing_kind.dart';

/// تابات الإشعارات (NT01): الكل، السوم، الرسائل، المتابَعين، الحساب.
/// [all] مش قسم حقيقي، بس فلتر.
enum NotificationCategory {
  all('all'),
  auction('auction'),
  messages('messages'),
  following('following'),
  account('account');

  NotificationCategory(this.apiValue);

  final String apiValue;

  static NotificationCategory fromApi(String? value) =>
      values.firstWhere((category) => category.apiValue == value, orElse: () => NotificationCategory.account);
}

/// نوع الإشعار: بيحدد الأيقونة ولونها، القسم، والزر («زد سومك»، «شوف السوم»، «تواصل مع البائع»).
enum NotificationType {
  /// «حدا سام أعلى منك!»
  outbid('outbid', NotificationCategory.auction),

  /// «باقي ساعتين على نهاية السوم»
  auctionEnding('auction_ending', NotificationCategory.auction),

  /// «سوم جديد على مشروع سمت عليه»
  newBid('new_bid', NotificationCategory.auction),

  /// «سومك هو الأعلى حالياً 👏»
  leadingBid('leading_bid', NotificationCategory.auction),

  /// «مبروك! رسى السوم عليك 🎉»
  auctionWon('auction_won', NotificationCategory.auction),

  /// «انتهى السوم»
  auctionEnded('auction_ended', NotificationCategory.auction),

  /// «بدأ سوم على مشروع بتتابعه»
  auctionStarted('auction_started', NotificationCategory.auction),

  /// «أبو فيصل أرسلك رسالة»
  message('message', NotificationCategory.messages),

  /// «سارة القحطاني نزّلت مشروع جديد»
  newListing('new_listing', NotificationCategory.following),

  /// «فهد العتيبي بلّش يتابعك»
  newFollower('new_follower', NotificationCategory.following),

  /// «مستخدم حظرك»
  blocked('blocked', NotificationCategory.account),

  /// توثيق الحساب، البلاغات، وتنبيهات الإدارة.
  account('account', NotificationCategory.account);

  NotificationType(this.apiValue, this.category);

  final String apiValue;
  final NotificationCategory category;

  static NotificationType fromApi(String? value) =>
      values.firstWhere((type) => type.apiValue == value, orElse: () => NotificationType.account);
}

/// وين بيفتح الإشعار: إعلان (بنوعه)، أو مستخدم (شات / بروفايل)، أو الاتنين (رسى السوم ← شات البائع عن الإعلان).
class NotificationTarget extends Equatable {
  const NotificationTarget({this.listingId, this.listingKind, this.listingTitle, this.userId});

  final String? listingId;
  final ListingKind? listingKind;
  final String? listingTitle;
  final String? userId;

  @override
  List<Object?> get props => [listingId, listingKind, listingTitle, userId];
}

class AppNotification extends Equatable {
  const AppNotification({
    required this.id,
    required this.type,
    required this.title,
    required this.body,
    required this.createdAt,
    this.read = false,
    this.actorName,
    this.actorAvatarUrl,
    this.target = const NotificationTarget(),
  });

  final String id;
  final NotificationType type;

  /// النصوص جاهزة من السيرفر بلغة المستخدم.
  final String title;
  final String body;
  final DateTime createdAt;
  final bool read;

  /// صاحب الإشعار (الرسالة، المتابعة، الإعلان الجديد): صورته بدل الأيقونة.
  final String? actorName;
  final String? actorAvatarUrl;
  final NotificationTarget target;

  NotificationCategory get category => type.category;

  AppNotification copyWith({bool? read}) => AppNotification(
    id: id,
    type: type,
    title: title,
    body: body,
    createdAt: createdAt,
    read: read ?? this.read,
    actorName: actorName,
    actorAvatarUrl: actorAvatarUrl,
    target: target,
  );

  @override
  List<Object?> get props => [id, type, title, body, createdAt, read, actorName, actorAvatarUrl, target];
}

/// صفحة الإشعارات: القائمة حسب التاب، وعدد غير المقروء بكل تاب (العدّادات البرتقالية).
class NotificationsFeed extends Equatable {
  const NotificationsFeed({required this.items, this.unreadCounts = const {}});

  final List<AppNotification> items;
  final Map<NotificationCategory, int> unreadCounts;

  int unreadIn(NotificationCategory category) => unreadCounts[category] ?? 0;

  @override
  List<Object?> get props => [items, unreadCounts];
}
