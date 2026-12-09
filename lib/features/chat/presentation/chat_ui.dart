import 'package:etmam/core/l10n/generated/app_localizations.dart';
import 'package:etmam/core/router/app_routes.dart';
import 'package:etmam/core/utils/arabic_date.dart';
import 'package:etmam/core/utils/currency_formatter.dart';
import 'package:etmam/features/chat/domain/entities/chat.dart';
import 'package:etmam/features/home/domain/entities/listing_kind.dart';

/// نصوص الشات اللي بتعتمد على الوقت والحالة (وقت القائمة، شيب اليوم، آخر ظهور، الكتم).
abstract final class ChatLabels {
  static const List<String> _weekdays = ['الإثنين', 'الثلاثاء', 'الأربعاء', 'الخميس', 'الجمعة', 'السبت', 'الأحد'];

  static DateTime _day(DateTime time) => DateTime(time.year, time.month, time.day);

  static int _daysAgo(DateTime time, DateTime now) => _day(now).difference(_day(time)).inDays;

  /// وقت آخر رسالة بالقائمة (CH01): «3:12 م» اليوم، «أمس»، اسم اليوم خلال الأسبوع، وإلا «12/11».
  static String listTime(AppLocalizations l10n, DateTime time, {DateTime? now}) {
    final days = _daysAgo(time, now ?? DateTime.now());
    if (days <= 0) return ArabicDate.time(time);
    if (days == 1) return l10n.yesterday;
    if (days < 7) return _weekdays[time.weekday - 1];
    return '${time.day}/${time.month}';
  }

  /// شيب اليوم بين الرسائل (CH03): «اليوم»، «أمس»، أو «12 نوفمبر 2026».
  static String dayChip(AppLocalizations l10n, DateTime time, {DateTime? now}) {
    final days = _daysAgo(time, now ?? DateTime.now());
    if (days <= 0) return l10n.today;
    if (days == 1) return l10n.yesterday;
    return ArabicDate.long(time);
  }

  static bool sameDay(DateTime a, DateTime b) => a.year == b.year && a.month == b.month && a.day == b.day;

  /// تحت الاسم بالتوب بار: «متصل الآن» أو «آخر ظهور اليوم 3:12 م».
  static String? presence(AppLocalizations l10n, ChatUser user, {DateTime? now}) {
    if (user.online) return l10n.onlineStatus;
    final seen = user.lastSeenAt;
    if (seen == null) return null;
    final days = _daysAgo(seen, now ?? DateTime.now());
    if (days <= 0) return l10n.lastSeenToday(ArabicDate.time(seen));
    if (days == 1) return l10n.lastSeenOn('${l10n.yesterday} ${ArabicDate.time(seen)}');
    return l10n.lastSeenOn(ArabicDate.long(seen));
  }

  /// معاينة آخر رسالة بالقائمة.
  static String preview(AppLocalizations l10n, ChatMessage message) {
    final body = switch (message.kind) {
      MessageKind.text => message.text,
      MessageKind.voice => l10n.voiceMessage,
      MessageKind.image => l10n.photoMessage,
      MessageKind.listing ||
      MessageKind.listingCard => message.text.isNotEmpty ? message.text : message.listing?.title ?? '',
    };
    return message.isMine ? l10n.youPrefix(body) : body;
  }

  /// «0:42».
  static String duration(int seconds) => '${seconds ~/ 60}:${(seconds % 60).toString().padLeft(2, '0')}';

  /// «450,000 ر.س · #5732».
  static String listingPriceLine(ChatListingRef listing) {
    final price = listing.price;
    final number = '#${listing.number}';
    return price == null ? number : '${CurrencyFormatter.format(price, listing.country)} · $number';
  }
}

extension MuteDurationLabel on MuteDuration {
  String label(AppLocalizations l10n) => switch (this) {
    MuteDuration.hour => l10n.muteHour,
    MuteDuration.eightHours => l10n.muteEightHours,
    MuteDuration.week => l10n.muteWeek,
    MuteDuration.always => l10n.muteAlways,
  };
}

extension ChatsFilterLabel on ChatsFilter {
  String label(AppLocalizations l10n) => switch (this) {
    ChatsFilter.all => l10n.chatsAll,
    ChatsFilter.unread => l10n.chatsUnread,
    ChatsFilter.archived => l10n.chatsArchived,
  };
}

/// الردود السريعة فوق مربع الكتابة.
abstract final class QuickReplies {
  /// محادثة بدأت من إعلان (CHD01).
  static List<String> aboutListing(AppLocalizations l10n) => [
    l10n.quickListingAvailable,
    l10n.quickViewing,
    l10n.quickMoreDetails,
    l10n.quickLocation,
  ];

  /// محادثة الدعم (ST11-1).
  static List<String> support(AppLocalizations l10n) => [
    l10n.quickVerification,
    l10n.quickAuctionQuestion,
    l10n.quickMyListing,
    l10n.quickReport,
    l10n.quickPayment,
  ];

  /// محادثة جديدة من البروفايل بدون إعلان (CH02).
  static List<String> general(AppLocalizations l10n) => [
    l10n.quickYourListings,
    l10n.quickViewing,
    l10n.quickSalam,
    l10n.quickLocation,
  ];
}

extension ChatListingRoute on ChatListingRef {
  /// صفحة تفاصيل الإعلان حسب نوعه («عرض الإعلان»).
  String get route => switch (kind) {
    ListingKind.auction => AppRoutes.auctionDetails(id),
    ListingKind.rent => AppRoutes.rentalDetails(id),
    ListingKind.private => AppRoutes.privateProjectDetails(id),
    ListingKind.sold => AppRoutes.soldProjectDetails(id),
    _ => AppRoutes.projectDetails(id),
  };
}
